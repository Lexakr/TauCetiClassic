import { useBackend } from '../backend';
import {
  Button,
  LabeledList,
  Section,
  ProgressBar,
  Box,
  Stack,
  Slider,
  Flex,
} from '../components';
import { Window } from '../layouts';

const SKILL_LABELS = {
  'Civilian exosuits': 'Гражданские экзокостюмы',
  'Combat exosuits': 'Боевые экзокостюмы',
  Police: 'Полицейская подготовка',
  Firearms: 'Огнестрельное оружие',
  'Melee weapons': 'Ближний бой',
  Engineering: 'Инженерия',
  Atmospherics: 'Атмосферика',
  Construction: 'Строительство',
  Chemistry: 'Химия',
  Research: 'Наука',
  Medical: 'Медицина',
  Surgery: 'Хирургия',
  Command: 'Командование',
};

const SPECIES_LABELS = {
  Human: 'Человек',
  Tajaran: 'Таяран',
  Unathi: 'Унатх',
  Skrell: 'Скрелл',
  Diona: 'Диона',
  Machine: 'КПБ',
  Vox: 'Вокс',
  Pluvian: 'Плувианец',
};

const CARTRIDGE_LABELS = {
  'USP cartridge': 'Картридж USP',
  'USP-5 cartridge': 'Картридж USP-5',
  'USP-7 cartridge': 'Картридж USP-7',
  'USP-10 cartridge': 'Картридж USP-10',
  'USP-15 cartridge': 'Картридж USP-15',
  'CSP-15 cartridge': 'Картридж CSP-15',
};

export const SkillsConsole = (props, context) => {
  const { act, data } = useBackend(context);
  // Extract `health` and `color` variables from the `data` object.
  const {
    skill_list,
    IQ,
    MDI,
    skill_min_value,
    skill_max_value,
    compatible_species,
    inserted_cartridge,
    cartridge_name,
    cartridge_unpacked,
    connected_table,
    cartridge_points,
    connected_patient,
    free_points,
    can_inject,
    power_usage,
    power_max,
    power_current,
  } = data;
  return (
    <Window resizable width={600} height={675}>
      <Window.Content scrollable>
        <Stack vertical>
          <Stack.Item>
            <Section title="Питание">
              <LabeledList>
                <LabeledList.Item label="Активное потребление">
                  {power_usage / 1000} кВт
                </LabeledList.Item>
                <LabeledList.Item label="Доступная энергия в отсеке">
                  {power_max !== 'No data' ? (
                    <ProgressBar
                      ranges={{
                        good: [0.5, Infinity],
                        average: [0.25, 0.5],
                        bad: [-Infinity, 0.25],
                      }}
                      value={power_current / power_max}
                    />
                  ) : (
                    <ProgressBar value={0} color="default">
                      Нет данных
                    </ProgressBar>
                  )}
                </LabeledList.Item>
              </LabeledList>
            </Section>
          </Stack.Item>
          <Stack.Item>
            <Stack>
              <Stack.Item width="40%" mr={1}>
                <Section title="Состояние пациента">
                  <LabeledList>
                    {!connected_table && (
                      <Box>Манипуляционный стол CMF не подключён</Box>
                    )}
                    {!connected_patient && <Box>Пациент не обнаружен</Box>}
                    {connected_table && connected_patient && (
                      <>
                        <LabeledList.Item label="IQ">{IQ}</LabeledList.Item>
                        <LabeledList.Item label="MDI">{MDI}</LabeledList.Item>
                      </>
                    )}
                  </LabeledList>
                </Section>
              </Stack.Item>
              <Stack.Item width="60%">
                <Section title="Информация о картридже">
                  {!inserted_cartridge && <Box>Картридж не вставлен</Box>}
                  {inserted_cartridge === 1 && (
                    <LabeledList>
                      <LabeledList.Item label="Установленный картридж">
                        {CARTRIDGE_LABELS[cartridge_name] || cartridge_name}
                        {!cartridge_unpacked && (
                          <Box as="span" m={5}>
                            <Button
                              icon="eject"
                              content="Извлечь картридж"
                              onClick={() => {
                                act('eject');
                              }}
                              style={{ marginLeft: 20 }}
                            />
                          </Box>
                        )}
                      </LabeledList.Item>
                      <LabeledList.Item label="Совместимые расы">
                        {compatible_species
                          .map((s) => SPECIES_LABELS[s] || s)
                          .join(', ')}
                      </LabeledList.Item>
                      <LabeledList.Item label="Доступно очков USP">
                        {cartridge_unpacked === 0 && cartridge_points}
                        {cartridge_unpacked === 1 && free_points}
                      </LabeledList.Item>
                    </LabeledList>
                  )}
                </Section>
              </Stack.Item>
            </Stack>
          </Stack.Item>

          {cartridge_unpacked === 0 && inserted_cartridge === 1 && (
            <Box textAlign="center">
              <Button
                onClick={() => {
                  act('unpack');
                }}
                fluid
                color="danger"
                tooltip="Это действие уничтожит картридж и начнёт процедуру модификации CMF.">
                Распаковать картридж
              </Button>
            </Box>
          )}
          {cartridge_unpacked === 1 && inserted_cartridge === 1 && (
            <Stack.Item>
              <Section title="Модификация CMF">
                {Object.keys(skill_list).map((skill) => {
                  return (
                    <LabeledList.Item
                      label={SKILL_LABELS[skill] || skill}
                      key={skill}>
                      <Flex inline width="100%">
                        <Flex.Item grow={1} mx={1}>
                          <Slider
                            onChange={(_e, value) => {
                              skill_list[skill] = value;

                              act('change_skill', skill_list);
                            }}
                            step={1}
                            value={skill_list[skill]}
                            maxValue={skill_max_value}
                            stepPixelSize={50}
                            minValue={skill_min_value}
                          />
                        </Flex.Item>
                      </Flex>
                    </LabeledList.Item>
                  );
                })}
                <Box textAlign="center">
                  <Button
                    onClick={() => {
                      act('inject');
                    }}
                    fluid
                    disabled={can_inject === 0}
                    color="green">
                    Ввести имплант
                  </Button>
                  <Button.Confirm
                    onClick={() => {
                      act('abort');
                    }}
                    fluid
                    color="danger"
                    confirmContent="Подтвердить">
                    Отменить
                  </Button.Confirm>
                </Box>
              </Section>
            </Stack.Item>
          )}
        </Stack>
      </Window.Content>
    </Window>
  );
};
