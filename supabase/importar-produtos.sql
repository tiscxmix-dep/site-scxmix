-- =====================================================================
--  SCX Mix — importação de produtos (orçamento nº 000246, 39 itens)
--  Cole no Supabase > SQL Editor > New query > Run.
--  Pode rodar de novo: produtos que já existem (mesmo código) só têm o
--  PREÇO atualizado; nome, foto, departamento e oferta não são mexidos.
-- =====================================================================

-- código interno do produto (o mesmo do sistema de vendas da loja)
alter table public.produtos add column if not exists codigo text;
create unique index if not exists produtos_codigo_key on public.produtos (codigo);

-- departamentos usados nesta lista (os que já existem não mudam)
insert into public.categorias (id, nome, icone, ordem, ativo) values
  ('cimento',     'Cimento e argamassa',  'cimento',     1, true),
  ('hidraulica',  'Hidráulica',           'hidraulica',  3, true),
  ('eletrica',    'Elétrica',             'eletrica',    4, true),
  ('tintas',      'Tintas',               'tintas',      5, true),
  ('ferramentas', 'Ferramentas',          'ferramentas', 6, true),
  ('utilidades',  'Utilidades',           'utilidades',  8, true),
  ('ferragens',   'Ferragens e fixação',  'caixa',       9, true),
  ('seguranca',   'EPI e segurança',      'seguranca',  10, true)
on conflict (id) do nothing;

-- produtos
insert into public.produtos (codigo, nome, categoria, unidade, preco) values
  ('5346', 'Ralo click com sacola 9,4 x 9,4 cm', 'hidraulica', 'unid.', 48.99),
  ('5347', 'Ralo click com sacola 15 x 15 cm', 'hidraulica', 'unid.', 69.00),
  ('3828', 'Colete refletivo com bolso e zíper', 'seguranca', 'unid.', 34.00),
  ('15', 'Adesivo para PVC Mundial Prime 17 g', 'hidraulica', 'unid.', 2.99),
  ('835', 'Adesivo para PVC Mundial MP90 17 g', 'hidraulica', 'unid.', 3.00),
  ('2363', 'Água-raz Farben 900 ml', 'tintas', 'unid.', 23.00),
  ('5691', 'Aguarrás Eucatex 5 litros', 'tintas', 'unid.', 114.00),
  ('1577', 'Aplicador de silicone Foxlux preto', 'ferramentas', 'unid.', 19.00),
  ('3968', 'Arame recozido liso nº 18 Metalwire 1 kg', 'ferragens', 'kg', 19.00),
  ('1569', 'Arco de serra fixo preto Max', 'ferramentas', 'unid.', 20.49),
  ('5129', 'Argamassa AC-I Quartzolit 20 kg', 'cimento', 'saco', 19.50),
  ('784', 'Bloco de espuma Gerplast 22 x 13 x 6 cm', 'tintas', 'unid.', 5.00),
  ('2735', 'Boia para caixa d''água ½ e ¾ Krona', 'hidraulica', 'unid.', 14.00),
  ('246', 'Breskal 1 litro', 'utilidades', 'unid.', 16.00),
  ('1934', 'Caixa de descarga Astra branca', 'hidraulica', 'unid.', 58.00),
  ('1956', 'Caixa de descarga Astra caramelo', 'hidraulica', 'unid.', 58.00),
  ('1935', 'Caixa de descarga Astra cinza clara', 'hidraulica', 'unid.', 58.00),
  ('1897', 'Mão francesa leve branca 25 cm Thompson', 'ferragens', 'unid.', 7.00),
  ('3065', 'Mão francesa leve 19 cm Fertak', 'ferragens', 'unid.', 7.00),
  ('5350', 'Cap para esgoto 100 mm Multilit', 'hidraulica', 'peça', 7.00),
  ('5694', 'Carrinho de mão cinza CH26', 'ferramentas', 'unid.', 135.00),
  ('698', 'Cavadeira articulada Tramontina com cabo 1,20 m', 'ferramentas', 'unid.', 120.00),
  ('3525', 'Cavadeira articulada Max 2 cabos 1,25 m', 'ferramentas', 'unid.', 69.00),
  ('12', 'Cola PVC com pincel Krona 175 g', 'hidraulica', 'unid.', 19.99),
  ('2706', 'Cola PVC Krona 850 g', 'hidraulica', 'unid.', 65.00),
  ('5141', 'Colher de pedreiro reta 8" Melfi', 'ferramentas', 'unid.', 15.00),
  ('1762', 'Colher de pedreiro 8" Pacetta 2002', 'ferramentas', 'unid.', 48.00),
  ('206', 'Conjunto 1 tomada 10 A Aria', 'eletrica', 'unid.', 9.00),
  ('4051', 'Conjunto 1 interruptor simples + 2 tomadas 10 A Aria', 'eletrica', 'unid.', 27.30),
  ('964', 'Corante líquido Tekbond 50 ml amarelo', 'tintas', 'unid.', 6.00),
  ('963', 'Corante líquido Tekbond 50 ml azul', 'tintas', 'unid.', 6.00),
  ('962', 'Corante líquido Tekbond 50 ml branco', 'tintas', 'unid.', 6.00),
  ('961', 'Corante líquido Tekbond 50 ml laranja', 'tintas', 'unid.', 6.00),
  ('960', 'Corante líquido Tekbond 50 ml marrom', 'tintas', 'unid.', 6.00),
  ('959', 'Corante líquido Tekbond 50 ml ocre', 'tintas', 'unid.', 6.00),
  ('958', 'Corante líquido Tekbond 50 ml preto', 'tintas', 'unid.', 6.00),
  ('957', 'Corante líquido Tekbond 50 ml verde', 'tintas', 'unid.', 6.00),
  ('956', 'Corante líquido Tekbond 50 ml vermelho', 'tintas', 'unid.', 6.00),
  ('955', 'Corante líquido Tekbond 50 ml violeta', 'tintas', 'unid.', 6.00)
on conflict (codigo) do update set preco = excluded.preco;

-- conferência: deve mostrar 39 produtos e soma R$ 1171.26
select count(*) as produtos_importados, sum(preco) as soma_precos
from public.produtos
where codigo in ('5346', '5347', '3828', '15', '835', '2363', '5691', '1577', '3968', '1569', '5129', '784', '2735', '246', '1934', '1956', '1935', '1897', '3065', '5350', '5694', '698', '3525', '12', '2706', '5141', '1762', '206', '4051', '964', '963', '962', '961', '960', '959', '958', '957', '956', '955');
