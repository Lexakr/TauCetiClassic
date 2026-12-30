import { toFixed } from 'common/math';
import { useBackend } from '../backend';
import {
  AnimatedNumber,
  Box,
  Button,
  Icon,
  Knob,
  LabeledControls,
  LabeledList,
  Section,
  Tooltip,
} from '../components';
import { formatRuSiUnit } from '../format';
import { Window } from '../layouts';

const CANISTER_LABEL_MAP = {
  CAUTION: 'ОСТОРОЖНО',
  N2O: 'N2O',
  Anesthetic: 'Анестетик',
  N2: 'N2',
  'N2 (Cooling)': 'N2 (охлажд.)',
  O2: 'O2',
  'O2 (Cryo)': 'O2 (крио)',
  Phoron: 'Форон',
  CO2: 'CO2',
  H2: 'H2',
  Air: 'Воздух',
  'Toxin (Bio)': 'Токсин (био)',
};

const formatCanisterName = (name) => {
  if (typeof name !== 'string') {
    return name;
  }
  const match = name.match(/^canister:?\s*\[(.+)\]$/i);
  if (!match) {
    return name;
  }
  const label = match[1];
  return `Канистра: [${CANISTER_LABEL_MAP[label] || label}]`;
};

export const Canister = (props, context) => {
  const { act, data } = useBackend(context);
  const {
    name,
    canLabel,
    portConnected,
    tankPressure,
    releasePressure,
    defaultReleasePressure,
    minReleasePressure,
    maxReleasePressure,
    valveOpen,
    hasHoldingTank,
    holdingTank,
  } = data;
  return (
    <Window width={350} height={232}>
      <Window.Content>
        <Section
          title={formatCanisterName(name)}
          buttons={
            <Button
              icon="pencil-alt"
              content="Маркировка"
              disabled={!canLabel}
              onClick={() => act('relabel')}
            />
          }>
          <LabeledControls>
            <LabeledControls.Item minWidth="74px" label="Давление">
              <AnimatedNumber
                value={tankPressure}
                format={(value) => {
                  if (value < 10000) {
                    return toFixed(value) + ' кПа';
                  }
                  return formatRuSiUnit(value * 1000, 1, 'Па');
                }}
              />
            </LabeledControls.Item>
            <LabeledControls.Item label="Регулятор">
              <Box position="relative" left="-8px">
                <Knob
                  size={1.25}
                  color={!!valveOpen && 'yellow'}
                  value={releasePressure}
                  unit="кПа"
                  minValue={minReleasePressure}
                  maxValue={maxReleasePressure}
                  step={5}
                  stepPixelSize={1}
                  onDrag={(e, value) =>
                    act('pressure', {
                      pressure: value,
                    })
                  }
                />
                <Button
                  fluid
                  position="absolute"
                  top="-2px"
                  right="-20px"
                  color="transparent"
                  icon="fast-forward"
                  tooltip="Максимум"
                  onClick={() =>
                    act('pressure', {
                      pressure: maxReleasePressure,
                    })
                  }
                />
                <Button
                  fluid
                  position="absolute"
                  top="16px"
                  right="-20px"
                  color="transparent"
                  icon="undo"
                  tooltip="Сбросить"
                  onClick={() =>
                    act('pressure', {
                      pressure: defaultReleasePressure,
                    })
                  }
                />
              </Box>
            </LabeledControls.Item>
            <LabeledControls.Item label="Клапан">
              <Button
                my={0.5}
                width="64px"
                lineHeight={2}
                fontSize="11px"
                color={
                  valveOpen ? (hasHoldingTank ? 'caution' : 'danger') : null
                }
                content={valveOpen ? 'Открыт' : 'Закрыт'}
                onClick={() => act('valve')}
              />
            </LabeledControls.Item>
            <LabeledControls.Item mr={1} label="Порт">
              <Box position="relative">
                <Icon
                  size={1.25}
                  name={portConnected ? 'plug' : 'times'}
                  color={portConnected ? 'good' : 'bad'}
                />
                <Tooltip
                  content={portConnected ? 'Подключён' : 'Отключён'}
                  position="top"
                />
              </Box>
            </LabeledControls.Item>
          </LabeledControls>
        </Section>
        <Section
          title="Вставленный баллон"
          buttons={
            !!hasHoldingTank && (
              <Button
                icon="eject"
                color={valveOpen && 'danger'}
                content="Извлечь"
                onClick={() => act('eject')}
              />
            )
          }>
          {!!hasHoldingTank && (
            <LabeledList>
              <LabeledList.Item label="Название">
                {holdingTank.name}
              </LabeledList.Item>
              <LabeledList.Item label="Давление">
                <AnimatedNumber value={holdingTank.tankPressure} /> кПа
              </LabeledList.Item>
            </LabeledList>
          )}
          {!hasHoldingTank && <Box color="average">Баллон не вставлен</Box>}
        </Section>
      </Window.Content>
    </Window>
  );
};
