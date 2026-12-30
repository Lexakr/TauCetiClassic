import { pluralizeRussian } from 'common/string';
import { useBackend } from '../backend';
import {
  AnimatedNumber,
  Box,
  Button,
  Dimmer,
  Flex,
  Knob,
  LabeledList,
  NumberInput,
  ProgressBar,
  RoundGauge,
  Section,
  Stack,
  Tabs,
} from '../components';
import { Window } from '../layouts';

const PATIENT_STATS = [
  { color: 'good', label: 'в сознании' },
  { color: 'average', label: 'без сознания' },
  { color: 'bad', label: 'мёртв' },
];

const DNA_BLOCK_ACTIONS = { SE: 'selectSEBlock', UI: 'selectUIBlock' };

const DATA_BOX_STYLE = {
  border: '2px solid rgba(62, 97, 137, 0.5)',
};

const DATA_BOX_BG = 'rgba(10, 10, 10, 0.5)';

const dnaDataTypeLabel = (type) =>
  type === 'ui' ? 'Уникальный идентификатор' : 'Структурные ферменты';

const dnaDataDescription = (buf) =>
  dnaDataTypeLabel(buf.type) + (buf.ue ? ' + уникальные ферменты' : '');

const formatRecordLabel = (label) =>
  label && label !== 'Empty' ? label : 'Без метки';

const INJECTOR_TOOLTIP = 'Подготовка следующего инъектора...';

export const DnaModifier = (props, context) => {
  const { act, data } = useBackend(context);
  const { selectedMenuKey, irradiating, hasScanner } = data;
  return (
    <Window resizable width={680} height={540}>
      <Window.Content scrollable={selectedMenuKey === 3 && !irradiating}>
        {!hasScanner ? (
          <Box bold color="bad" fontSize="24px" textAlign="center" mt={5}>
            Сканер не обнаружен! Установите сканер рядом с консолью.
          </Box>
        ) : (
          <>
            <Scanner />
            <Tabs fluid>
              <Tabs.Tab
                icon="dna"
                selected={selectedMenuKey === 1}
                onClick={() => act('selectMenuKey', { menu: 1 })}>
                Изменить У.И.
              </Tabs.Tab>
              <Tabs.Tab
                icon="dna"
                selected={selectedMenuKey === 2}
                onClick={() => act('selectMenuKey', { menu: 2 })}>
                Изменить С.Ф.
              </Tabs.Tab>
              <Tabs.Tab
                icon="database"
                selected={selectedMenuKey === 3}
                onClick={() => act('selectMenuKey', { menu: 3 })}>
                Буферы переноса
              </Tabs.Tab>
              <Tabs.Tab
                icon="flask"
                selected={selectedMenuKey === 4}
                onClick={() => act('selectMenuKey', { menu: 4 })}>
                Реагенты
              </Tabs.Tab>
            </Tabs>
            <MainScreen />
          </>
        )}
      </Window.Content>
      {!!irradiating && (
        <Dimmer textAlign="center">
          <h1>Облучение пациента</h1>
          <h3>
            {`${pluralizeRussian(
              irradiating,
              'Осталась',
              'Осталось',
              'Осталось'
            )} ${irradiating} ${pluralizeRussian(
              irradiating,
              'секунда',
              'секунды',
              'секунд'
            )}.`}
          </h3>
        </Dimmer>
      )}
    </Window>
  );
};

const Scanner = (props, context) => {
  const { data } = useBackend(context);
  const { occupant } = data;
  return (
    <Section title="Сканер" buttons={<ScannerButtons />}>
      {!occupant ? (
        <Box color="average">Камера пуста.</Box>
      ) : !occupant.isViableSubject ? (
        <Box color="bad">
          Структура ДНК пациента необратимо разрушена. Поместите пациента с
          неповреждённой структурой ДНК.
        </Box>
      ) : (
        <Flex align="center">
          <Flex.Item>
            <LabeledList>
              <LabeledList.Item label="Пациент" preserveWhitespace>
                {occupant.name}
                {' — '}
                <Box inline color={PATIENT_STATS[occupant.stat].color}>
                  {PATIENT_STATS[occupant.stat].label}
                </Box>
              </LabeledList.Item>
              <LabeledList.Item label="Здоровье">
                <ProgressBar
                  minValue={occupant.minHealth}
                  maxValue={occupant.maxHealth}
                  value={occupant.health}
                  minWidth={12}
                  ranges={{
                    good: [occupant.maxHealth * 0.5, Infinity],
                    average: [0, occupant.maxHealth * 0.5],
                    bad: [-Infinity, 0],
                  }}
                />
              </LabeledList.Item>
              <LabeledList.Item label="Уникальные ферменты">
                {occupant.uniqueEnzymes}
              </LabeledList.Item>
            </LabeledList>
          </Flex.Item>
          <Flex.Item grow>
            <Flex align="center" justify="space-evenly" direction="column">
              <Flex.Item>
                <RoundGauge
                  size={2.5}
                  value={occupant.radiationLevel}
                  minValue={0}
                  maxValue={100}
                  format={() => ''}
                  ranges={{
                    good: [0, 49],
                    average: [50, 74],
                    bad: [75, 100],
                  }}
                />
              </Flex.Item>
              <Flex.Item>
                <LabeledList>
                  <LabeledList.Item label="Уровень облучения">
                    {occupant.radiationLevel}
                  </LabeledList.Item>
                </LabeledList>
              </Flex.Item>
            </Flex>
          </Flex.Item>
        </Flex>
      )}
    </Section>
  );
};

const ScannerButtons = (props, context) => {
  const { act, data } = useBackend(context);
  const { opened, locked } = data;
  return (
    <>
      <Button
        selected={!opened}
        icon={opened ? 'door-open' : 'door-closed'}
        onClick={() => act('toggleOpen')}>
        {opened ? 'Открыто' : 'Закрыто'}
      </Button>
      <Button
        selected={locked}
        disabled={opened}
        icon={locked ? 'lock' : 'lock-open'}
        onClick={() => act('toggleLock')}>
        {locked ? 'Заблокировано' : 'Разблокировано'}
      </Button>
    </>
  );
};

const EmitterControls = (props, context) => {
  const { act, data } = useBackend(context);
  const {
    maxRadiationIntensity,
    maxRadiationDuration,
    radiationIntensity,
    radiationDuration,
    selectedUITarget,
  } = data;
  const { showUITarget } = props;

  return (
    <Box>
      <Knob
        value={radiationDuration}
        minValue={2}
        maxValue={maxRadiationDuration}
        stepPixelSize={4}
        size={2}
        mb={1}
        ranges={{
          good: [2, 8],
          average: [9, 14],
          bad: [15, 20],
        }}
        onChange={(e, value) => act('radiationDuration', { duration: value })}
      />
      <Box textAlign="center">
        <Box inline preserveWhitespace color="grey" mb={2}>
          Длительность:{' '}
        </Box>
        <AnimatedNumber value={radiationDuration} />
      </Box>
      <Knob
        value={radiationIntensity}
        minValue={1}
        maxValue={maxRadiationIntensity}
        stepPixelSize={4}
        size={2}
        mb={1}
        ranges={{
          good: [1, 3],
          average: [4, 6],
          bad: [7, 10],
        }}
        onChange={(e, value) => act('radiationIntensity', { intensity: value })}
      />
      <Box textAlign="center">
        <Box inline preserveWhitespace color="grey" mb={2}>
          Интенсивность:{' '}
        </Box>
        <AnimatedNumber value={radiationIntensity} />
      </Box>
      {!!showUITarget && (
        <Box textAlign="center">
          <Box inline preserveWhitespace color="grey" mb={2}>
            Цель У.И.:{' '}
          </Box>
          <NumberInput
            value={selectedUITarget}
            minValue={0}
            maxValue={15}
            stepPixelSize={4}
            width="30px"
            onChange={(e, value) => act('changeUITarget', { target: value })}
            format={(num) => num.toString(16).toUpperCase()}
          />
        </Box>
      )}
    </Box>
  );
};

const DnaBlocks = (props, context) => {
  const { act } = useBackend(context);
  const { dnaString, selectedBlock, selectedSubBlock, dnaBlockSize, dnaType } =
    props;

  const characters = dnaString.toUpperCase().split('');
  const blocks = [];
  for (let i = 0; i < characters.length; i += dnaBlockSize) {
    blocks.push(characters.slice(i, i + dnaBlockSize));
  }

  const action = DNA_BLOCK_ACTIONS[dnaType];

  return (
    <Flex wrap justify="space-evenly">
      {blocks.map((block, blockIndex) => (
        <Flex.Item key={blockIndex} inline>
          <Box
            style={{ border: '1px solid rgba(62, 97, 137, 0.5)' }}
            backgroundColor="rgba(10, 10, 10, 0.5)"
            inline
            m={1}
            p={0.5}
            nowrap
            width="90px"
            textAlign="right">
            <Box preserveWhitespace mr="5px" inline color="rgba(170,170,170,1)">
              {blockIndex + 1}
            </Box>
            {block.map((char, charIndex) => {
              const index = blockIndex * dnaBlockSize + charIndex;
              return (
                <Button
                  selected={
                    index ===
                    dnaBlockSize * (selectedBlock - 1) + selectedSubBlock - 1
                  }
                  key={index}
                  width="1.5em"
                  align="center"
                  onClick={() =>
                    act(action, {
                      block: blockIndex + 1,
                      subblock: charIndex + 1,
                    })
                  }>
                  {char}
                </Button>
              );
            })}
          </Box>
        </Flex.Item>
      ))}
    </Flex>
  );
};

const DnaModifyScreen = (props, context) => {
  const { act, data } = useBackend(context);
  const {
    occupant,
    dnaBlockSize,
    selectedUIBlock,
    selectedUISubBlock,
    selectedSEBlock,
    selectedSESubBlock,
  } = data;
  const { dnaType, title, dnaField, pulseAction, showUITarget } = props;

  const selectedBlock = dnaType === 'UI' ? selectedUIBlock : selectedSEBlock;
  const selectedSubBlock =
    dnaType === 'UI' ? selectedUISubBlock : selectedSESubBlock;

  return (
    <Stack>
      <Stack.Item grow>
        <Section fill title={title}>
          {!occupant ? (
            <Box color="average">Пациент не обнаружен.</Box>
          ) : !occupant.isViableSubject ? (
            <Box color="bad">Структура ДНК пациента необратимо разрушена.</Box>
          ) : (
            <DnaBlocks
              dnaString={occupant[dnaField]}
              selectedBlock={selectedBlock}
              selectedSubBlock={selectedSubBlock}
              dnaBlockSize={dnaBlockSize}
              dnaType={dnaType}
            />
          )}
        </Section>
      </Stack.Item>
      <Stack.Item>
        <Section fill title="Излучатель" width="205px">
          <EmitterControls showUITarget={showUITarget} />
          <Box textAlign="center">
            <Button
              icon="radiation"
              m={1}
              disabled={!occupant?.isViableSubject}
              onClick={() => act(pulseAction)}>
              Облучить блок
            </Button>
            <Button
              m={1}
              icon="triangle-exclamation"
              disabled={!occupant?.isViableSubject}
              onClick={() => act('pulseRadiation')}>
              Импульс радиации
            </Button>
          </Box>
        </Section>
      </Stack.Item>
    </Stack>
  );
};

const TransferBuffersScreen = (props, context) => {
  const { act, data } = useBackend(context);
  const { buffers, occupant, isInjectorReady, hasDisk, disk } = data;
  return (
    <Section title="Буферы переноса">
      {buffers.map((buf, index) => (
        <BufferEntry
          key={index}
          buf={buf}
          index={index}
          occupant={occupant}
          isInjectorReady={isInjectorReady}
          hasDisk={hasDisk}
          act={act}
        />
      ))}
      <DataDiskSection disk={disk} hasDisk={hasDisk} act={act} />
    </Section>
  );
};

const BufferEntry = (props) => {
  const { buf, index, occupant, isInjectorReady, hasDisk, act } = props;
  const bufferId = index + 1;
  return (
    <Box mb={3}>
      <Flex mb={1} align="baseline">
        <Flex.Item grow bold preserveWhitespace>
          {'Буфер ' + bufferId}
        </Flex.Item>
        <Flex.Item align="right">
          <Button
            icon="xmark"
            mb={-5}
            tooltip="Очистить буфер"
            color="bad"
            disabled={!buf.data}
            onClick={() =>
              act('bufferOption', { bufferId, bufferOption: 'clear' })
            }
          />
        </Flex.Item>
      </Flex>
      <Box p={1} style={DATA_BOX_STYLE} backgroundColor={DATA_BOX_BG}>
        <LabeledList>
          {buf.data ? (
            <>
              <LabeledList.Item label="Метка">
                {formatRecordLabel(buf.label)}
                <Button
                  icon="pen-to-square"
                  ml={1}
                  tooltip="Изменить метку"
                  onClick={() =>
                    act('bufferOption', {
                      bufferId,
                      bufferOption: 'changeLabel',
                    })
                  }
                />
              </LabeledList.Item>
              <LabeledList.Item label="Субъект">
                {buf.owner || 'Неизвестно'}
              </LabeledList.Item>
              <LabeledList.Item label="Данные">
                {dnaDataDescription(buf)}
              </LabeledList.Item>
            </>
          ) : (
            <Box color="grey" pl={1}>
              Пусто.
            </Box>
          )}
          <LabeledList.Item label="Действия">
            <Button
              icon="download"
              disabled={!hasDisk && !occupant}
              onClick={() =>
                act('bufferOption', { bufferId, bufferOption: 'loadFrom' })
              }>
              Загрузить из...
            </Button>
            <Button
              icon="syringe"
              disabled={!buf.data || !isInjectorReady}
              tooltip={!isInjectorReady ? INJECTOR_TOOLTIP : ''}
              onClick={() =>
                act('bufferOption', {
                  bufferId,
                  bufferOption: 'createInjector',
                })
              }>
              Инъектор
            </Button>
            <Button
              icon="syringe"
              disabled={!buf.data || !isInjectorReady}
              tooltip={!isInjectorReady ? INJECTOR_TOOLTIP : ''}
              onClick={() =>
                act('bufferOption', {
                  bufferId,
                  bufferOption: 'createInjector',
                  createBlockInjector: 1,
                })
              }>
              Блочный инъектор
            </Button>
            <Button
              icon="radiation"
              disabled={!buf.data || !occupant}
              onClick={() =>
                act('bufferOption', { bufferId, bufferOption: 'transfer' })
              }>
              Перенести пациенту
            </Button>
            <Button
              icon="floppy-disk"
              disabled={!hasDisk || !buf.data}
              onClick={() =>
                act('bufferOption', { bufferId, bufferOption: 'saveDisk' })
              }>
              На дискету
            </Button>
          </LabeledList.Item>
        </LabeledList>
      </Box>
    </Box>
  );
};

const DataDiskSection = (props) => {
  const { disk, hasDisk, act } = props;
  return (
    <Box>
      <Flex mb={1} align="baseline">
        <Flex.Item grow bold preserveWhitespace>
          ДНК-дискета
        </Flex.Item>
        <Flex.Item align="right">
          <Button
            icon="eject"
            mb={-5}
            mr={1}
            tooltip="Извлечь дискету"
            disabled={!hasDisk}
            onClick={() => act('ejectDisk')}
          />
        </Flex.Item>
        <Flex.Item align="right">
          <Button
            icon="xmark"
            mb={-5}
            tooltip="Очистить дискету"
            color="bad"
            disabled={!disk?.data}
            onClick={() => act('wipeDisk')}
          />
        </Flex.Item>
      </Flex>
      <Box p={1} style={DATA_BOX_STYLE} backgroundColor={DATA_BOX_BG}>
        <LabeledList>
          {!!hasDisk &&
            (disk?.data ? (
              <>
                <LabeledList.Item label="Метка">
                  {formatRecordLabel(disk.label)}
                </LabeledList.Item>
                <LabeledList.Item label="Субъект">
                  {disk.owner || 'Неизвестно'}
                </LabeledList.Item>
                <LabeledList.Item label="Данные">
                  {dnaDataDescription(disk)}
                </LabeledList.Item>
              </>
            ) : (
              <Box color="grey" pl={1}>
                Дискета пуста.
              </Box>
            ))}
          {!hasDisk && (
            <Box color="grey" pl={1}>
              Дискета не вставлена.
            </Box>
          )}
        </LabeledList>
      </Box>
    </Box>
  );
};

const ChemicalsScreen = (props, context) => {
  const { act, data } = useBackend(context);
  const { occupant, beaker, injectAmount } = data;
  return (
    <Section
      fill
      title="Введение реагентов"
      buttons={
        <Button
          icon="eject"
          disabled={!beaker}
          onClick={() => act('ejectBeaker')}>
          Извлечь мензурку
        </Button>
      }>
      {!beaker ? (
        <Box color="average">Мензурка не обнаружена.</Box>
      ) : (
        <LabeledList>
          <LabeledList.Item label={beaker.label || 'Мензурка'}>
            <ProgressBar
              value={beaker.volume}
              maxValue={beaker.maxVolume}
              maxWidth={20}>
              {`${beaker.volume}/${beaker.maxVolume} ${pluralizeRussian(
                beaker.maxVolume,
                'юнит',
                'юнита',
                'юнитов'
              )}`}
            </ProgressBar>
          </LabeledList.Item>
          <LabeledList.Item label="Ввести">
            <NumberInput
              inline
              value={injectAmount}
              minValue={0}
              maxValue={beaker.volume}
              onChange={(e, value) => act('injectAmount', { amount: value })}
            />
            <Button
              inline
              icon="syringe"
              tooltip="Ввести реагенты"
              disabled={!injectAmount || !occupant}
              onClick={() => act('injectRejuvenators')}
            />
          </LabeledList.Item>
        </LabeledList>
      )}
    </Section>
  );
};

const SCREEN_COMPONENTS = {
  1: DnaModifyScreen,
  2: DnaModifyScreen,
  3: TransferBuffersScreen,
  4: ChemicalsScreen,
};

const SCREEN_PARAMS = {
  1: {
    dnaType: 'UI',
    title: 'Изменение уникального идентификатора',
    dnaField: 'uniqueIdentity',
    pulseAction: 'pulseUIRadiation',
    showUITarget: true,
  },
  2: {
    dnaType: 'SE',
    title: 'Изменение структурных ферментов',
    dnaField: 'structuralEnzymes',
    pulseAction: 'pulseSERadiation',
    showUITarget: false,
  },
};

const MainScreen = (props, context) => {
  const { data } = useBackend(context);
  const { selectedMenuKey } = data;
  const ScreenComponent = SCREEN_COMPONENTS[selectedMenuKey];
  if (!ScreenComponent) {
    return null;
  }
  const screenParams = SCREEN_PARAMS[selectedMenuKey];
  return screenParams ? (
    <ScreenComponent {...screenParams} />
  ) : (
    <ScreenComponent />
  );
};
