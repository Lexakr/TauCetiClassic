import { useBackend } from '../../backend';
import {
  Box,
  Section,
  LabeledList,
  Button,
  AnimatedNumber,
  ProgressBar,
} from '../../components';

export const PortableBasicInfo = (props, context) => {
  const { act, data } = useBackend(context);
  const {
    connected,
    holding,
    on,
    pressure,
    power_draw,
    cell_charge,
    cell_maxcharge,
  } = data;

  const cell_chargepercent = cell_charge / cell_maxcharge;

  return (
    <>
      <Section
        title="Состояние"
        buttons={
          <Button
            icon={on ? 'power-off' : 'times'}
            content={on ? 'Вкл.' : 'Выкл.'}
            selected={on}
            onClick={() => act('power')}
          />
        }>
        <LabeledList>
          <LabeledList.Item label="Давление">
            <AnimatedNumber value={pressure} />
            {' кПа'}
          </LabeledList.Item>
          <LabeledList.Item label="Порт" color={connected ? 'good' : 'average'}>
            {connected ? 'Подключён' : 'Отключён'}
          </LabeledList.Item>
        </LabeledList>
      </Section>
      <Section title="Аккумулятор">
        <LabeledList>
          <LabeledList.Item label="Нагрузка">
            <AnimatedNumber value={power_draw} />
            {' Вт'}
          </LabeledList.Item>
          <LabeledList.Item label="Заряд">
            <ProgressBar
              ranges={{
                bad: [-Infinity, 0.1],
                average: [0.1, 0.6],
                good: [0.6, Infinity],
              }}
              value={cell_chargepercent}
            />
          </LabeledList.Item>
        </LabeledList>
      </Section>
      <Section
        title="Вставленный баллон"
        minHeight="82px"
        buttons={
          <Button
            icon="eject"
            content="Извлечь"
            disabled={!holding}
            onClick={() => act('eject')}
          />
        }>
        {holding ? (
          <LabeledList>
            <LabeledList.Item label="Название">{holding.name}</LabeledList.Item>
            <LabeledList.Item label="Давление">
              <AnimatedNumber value={holding.pressure} />
              {' кПа'}
            </LabeledList.Item>
          </LabeledList>
        ) : (
          <Box color="average">Баллон не вставлен</Box>
        )}
      </Section>
    </>
  );
};
