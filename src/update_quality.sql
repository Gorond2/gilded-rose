CREATE OR REPLACE FUNCTION update_quality()
RETURNS void
LANGUAGE plpgsql
AS $$
DECLARE
  l_item RECORD;
  l_name item.name%TYPE;
  l_sell_in item.sell_in%TYPE;
  l_quality item.quality%TYPE;
BEGIN
  update item
    set  sell_in = sell_in + 1,
         quality = 80
where name = 'Sulfuras, Hand of Ragnaros';

update item
   set quality = case 
            when sell_in <= 10 and quality <= 48
                then quality + 2
            when sell_in <= 5 and quality <= 47
                then quality + 3
            when quality <= 49 and sell_in > 10
                then quality + 1
            else quality
       end,
       sell_in - 1
 where name = 'Aged Brie'
   and quality < 50;
   
update item
   set quality = case 
            when sell_in <= 10 and sell_in >= 0 and quality <= 48
                then quality + 2
            when sell_in <= 5 and sell_in >= 0 and quality <= 47
                then quality + 3
            when quality <= 49 and sell_in >= 0 and sell_in > 10
                then quality + 1
            else 0
       end ,
       sell_in = sell_in - 1
 where name = 'Backstage passes to a TAFKAL80ETC concert'
   and quality < 50
   and sell_in >= 0;
   
update item
   set quality = case 
            when quality > 0 
                then quality - 1
            else 0
       end ,
       sell_in = sell_in - 1
 where name not in ('Backstage passes to a TAFKAL80ETC concert', 'Sulfuras, Hand of Ragnaros',
                   'Aged Brie')
   and name not like 'Conjured%'
   and sell_in >= 0;


END;
$$;

