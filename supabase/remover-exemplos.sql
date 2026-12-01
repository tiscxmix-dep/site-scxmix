-- =====================================================================
--  SCX Mix — remove os 22 produtos de EXEMPLO (os que vieram com o site)
--  Só apaga produtos sem código e com estes nomes exatos. Os produtos
--  importados da loja (com código) e os que você cadastrou não são tocados.
-- =====================================================================
delete from public.produtos
where codigo is null
  and nome in (
    'Cimento CP II 50 kg',
    'Argamassa AC-I 20 kg',
    'Cal hidratada 20 kg',
    'Tijolo baiano 8 furos',
    'Bloco de concreto 14×19×39',
    'Tubo PVC soldável 25 mm 6 m',
    'Caixa d''água 1000 L',
    'Torneira de jardim metal ½"',
    'Cabo flexível 2,5 mm rolo 100 m',
    'Tomada 2P+T 10 A',
    'Lâmpada LED 12 W',
    'Tinta acrílica premium 18 L',
    'Massa corrida PVA 25 kg',
    'Rolo de lã 23 cm com cabo',
    'Carrinho de mão 60 L',
    'Colher de pedreiro 8"',
    'Trena 5 m',
    'Piso cerâmico 60×60 acetinado',
    'Rejunte flexível 1 kg',
    'Balde plástico 12 L',
    'Mangueira de jardim 20 m',
    'Vassoura de pelo 40 cm'
  );

-- banners de exemplo apontavam para o produto "Cimento CP II": tira essa ação
update public.banners set botao_acao = null
where botao_acao ~ '^prod:[0-9]+$'
  and substring(botao_acao from 6)::bigint not in (select id from public.produtos);

-- departamentos de exemplo que ficaram vazios saem do site (não são apagados)
update public.categorias c set ativo = false
where not exists (select 1 from public.produtos p where p.categoria = c.id);
