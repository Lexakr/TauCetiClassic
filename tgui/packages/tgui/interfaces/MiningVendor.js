import { createSearch } from 'common/string';
import { useBackend, useLocalState } from '../backend';
import {
  Box,
  Button,
  Collapsible,
  Dropdown,
  Flex,
  Input,
  Table,
} from '../components';
import { formatMoney } from '../format';
import { Window } from '../layouts';
import { MiningUser } from './common/Mining';
import { classes } from 'common/react';

const DEFAULT_SORT = 'По алфавиту';

const sortTypes = {
  'По алфавиту': (a, b) => a - b,
  'По доступности': (a, b) => -(a.affordable - b.affordable),
  'По цене': (a, b) => a.price - b.price,
};

const CATEGORY_LABELS = {
  Gear: 'Снаряжение',
  Consumables: 'Расходники',
  Upgrades: 'Улучшения',
  Miscellaneous: 'Разное',
};

const ITEM_LABELS = {
  'GPS Device': 'GPS-навигатор',
  Stimpack: 'Стимпак',
  'lipozine pill': 'Таблетка липозина',
  'leporazine autoinjector': 'Автоинъектор лепоразина',
  'Stimpack Bundle': 'Набор стимпаков',
  'Space first-aid kit': 'Космическая аптечка',
  'Standart capsule': 'Стандартная капсула',
  'Improved capsule': 'Улучшенная капсула',
  'Elite capsule(Bar)': 'Элитная капсула (бар)',
  'Accelerator resources upgrade': 'Улучшение ускорителя: ресурсы',
  'Accelerator damage upgrade': 'Улучшение ускорителя: урон',
  'Accelerator recharge upgrade': 'Улучшение ускорителя: перезарядка',
  'Accelerator range upgrade': 'Улучшение ускорителя: дальность',
  'Expander for accelerator': 'Расширитель ускорителя',
  Chili: 'Острый чили',
  Vodka: 'Водка',
  Soap: 'Мыло',
  'Alien toy': 'Игрушечный лицехват',
  'Point card': 'Карта очков',
  'Space cash': 'Космические кредиты',
  'Mining voucher': 'Шахтёрский ваучер',
};

export const MiningVendor = (props, context) => {
  return (
    <Window width={430} height={450}>
      <Window.Content className="Layout__content--flexColumn" scrollable>
        <MiningUser insertIdText="Вставьте ID-карту, чтобы совершать покупки." />
        <MiningVendorSearch />
        <MiningVendorItems />
      </Window.Content>
    </Window>
  );
};

const MiningVendorItems = (props, context) => {
  const { act, data } = useBackend(context);
  const { has_id, id, items } = data;
  // Search thingies
  const [searchText, _setSearchText] = useLocalState(context, 'search', '');
  const [sortOrder, _setSortOrder] = useLocalState(
    context,
    'sort',
    DEFAULT_SORT
  );
  const [descending, _setDescending] = useLocalState(
    context,
    'descending',
    false
  );
  const searcher = createSearch(searchText, (item) => {
    const displayName = ITEM_LABELS[item[0]] || item[0];
    return `${displayName} ${item[0]}`;
  });

  let has_contents = false;
  let contents = Object.entries(items).map((kv, _i) => {
    let items_in_cat = Object.entries(kv[1])
      .filter(searcher)
      .map((kv2) => {
        kv2[1].affordable = has_id && id.points >= kv2[1].price;
        return kv2[1];
      })
      .sort(sortTypes[sortOrder]);
    if (items_in_cat.length === 0) {
      return;
    }
    if (descending) {
      items_in_cat = items_in_cat.reverse();
    }

    has_contents = true;
    return (
      <MiningVendorItemsCategory
        key={kv[0]}
        title={kv[0]}
        items={items_in_cat}
      />
    );
  });
  return (
    <Flex.Item grow="1">
      {has_contents ? (
        contents
      ) : (
        <Box color="label">Подходящих товаров не найдено!</Box>
      )}
    </Flex.Item>
  );
};

const MiningVendorSearch = (props, context) => {
  const [_searchText, setSearchText] = useLocalState(context, 'search', '');
  const [sortOrder, setSortOrder] = useLocalState(
    context,
    'sort',
    DEFAULT_SORT
  );
  const [descending, setDescending] = useLocalState(
    context,
    'descending',
    false
  );
  return (
    <Box mb="0.5rem">
      <Flex width="100%">
        <Flex.Item grow="1" mr="0.5rem">
          <Input
            placeholder="Поиск по названию..."
            width="100%"
            autoFocus
            onInput={(_e, value) => setSearchText(value)}
          />
        </Flex.Item>
        <Flex.Item basis="35%">
          <Dropdown
            selected={sortOrder}
            options={Object.keys(sortTypes)}
            width="100%"
            lineHeight="19px"
            onSelected={(v) => setSortOrder(v)}
          />
        </Flex.Item>
        <Flex.Item>
          <Button
            icon={descending ? 'arrow-down' : 'arrow-up'}
            height="19px"
            tooltip={descending ? 'По убыванию' : 'По возрастанию'}
            tooltipPosition="bottom-start"
            ml="0.5rem"
            onClick={() => setDescending(!descending)}
          />
        </Flex.Item>
      </Flex>
    </Box>
  );
};

const MiningVendorItemsCategory = (properties, context) => {
  const { act, data } = useBackend(context);
  const { title, items, ...rest } = properties;
  return (
    <Collapsible open title={CATEGORY_LABELS[title] || title} {...rest}>
      {items.map((item) => (
        <Table key={item.name}>
          <Table.Cell collapsing>
            <span
              className={classes(['equipment_locker32x32', item.path])}
              style={{
                'vertical-align': 'middle',
                'horizontal-align': 'middle',
              }}
            />
          </Table.Cell>
          <Table.Cell>{ITEM_LABELS[item.name] || item.name}</Table.Cell>
          <Table.Cell collapsing textAlign="center">
            <Button
              fluid
              icon="certificate"
              disabled={!data.has_id || data.id.points < item.price}
              content={formatMoney(item.price)}
              onClick={() =>
                act('purchase', {
                  cat: title,
                  name: item.name,
                })
              }
            />
          </Table.Cell>
        </Table>
      ))}
    </Collapsible>
  );
};
