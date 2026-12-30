import { toFixed } from 'common/math';
import { pluralizeRussian } from 'common/string';
import { useBackend } from '../backend';
import {
  Box,
  Button,
  AnimatedNumber,
  LabeledList,
  NumberInput,
  ProgressBar,
  Section,
} from '../components';
import { Window } from '../layouts';

export const ChemDispenser = (_, context) => {
  const { act, data } = useBackend(context);
  const {
    amount,
    energy,
    maxEnergy,
    isBeakerLoaded,
    glass,
    beakerContents,
    beakerCurrentVolume,
    beakerMaxVolume,
    chemicals,
  } = data;

  const DISPENSE_AMOUNTS = [5, 10, 20, 30, 40];
  const energyValue = toFixed(energy);

  return (
    <Window width={440} height={650}>
      <Window.Content>
        <Section title="Состояние">
          <LabeledList>
            <LabeledList.Item label="Энергия">
              <ProgressBar value={energy / maxEnergy}>
                {`${energyValue} ${pluralizeRussian(
                  energyValue,
                  'юнит',
                  'юнита',
                  'юнитов'
                )}`}
              </ProgressBar>
            </LabeledList.Item>
          </LabeledList>
        </Section>
        <Section
          title="Выдача"
          buttons={
            <>
              {DISPENSE_AMOUNTS.map((amountSel) => (
                <Button
                  key={amountSel}
                  icon={'plus'}
                  align={'center'}
                  content={amountSel}
                  selected={amountSel === amount}
                  onClick={() =>
                    act('change_amount', {
                      new_amount: amountSel,
                    })
                  }
                />
              ))}
              <NumberInput
                width={'40px'}
                animated={1}
                step={5}
                minValue={1}
                maxValue={100}
                stepPixelSize={3}
                value={amount}
                onChange={(_, value) =>
                  act('change_amount', {
                    new_amount: value,
                  })
                }
              />
            </>
          }>
          {chemicals.map((chemical) => (
            <Button
              disabled={!isBeakerLoaded}
              key={chemical.id}
              icon={'tint'}
              width={'132px'}
              lineHeight={1.75}
              content={chemical.title}
              onClick={() =>
                act('dispense', {
                  chemical: chemical.id,
                })
              }
            />
          ))}
        </Section>
        <Section
          title={glass ? 'Содержимое стакана' : 'Содержимое мензурки'}
          buttons={
            <Button
              content={glass ? 'Извлечь стакан' : 'Извлечь мензурку'}
              icon={'eject'}
              disabled={!isBeakerLoaded}
              onClick={() => act('eject_beaker')}
            />
          }>
          <LabeledList>
            <LabeledList.Item label={glass ? 'Стакан' : 'Мензурка'}>
              {(isBeakerLoaded && (
                <>
                  <AnimatedNumber initial={0} value={beakerCurrentVolume} />/
                  {beakerMaxVolume}{' '}
                  {pluralizeRussian(beakerMaxVolume, 'юнит', 'юнита', 'юнитов')}
                </>
              )) ||
                (glass ? 'Стакан не установлен' : 'Мензурка не установлена')}
            </LabeledList.Item>
            <LabeledList.Item label="Содержимое">
              <Box color="label">
                {(!isBeakerLoaded && 'Нет данных') ||
                  (beakerContents.length === 0 && 'Пусто')}
              </Box>
              {beakerContents.map((chemical) => (
                <Box key={chemical.name} color="label">
                  <AnimatedNumber initial={0} value={chemical.volume}>
                    {(formatted) =>
                      `${formatted} ${pluralizeRussian(
                        formatted,
                        'юнит',
                        'юнита',
                        'юнитов'
                      )}`
                    }
                  </AnimatedNumber>{' '}
                  — {chemical.name}
                </Box>
              ))}
            </LabeledList.Item>
          </LabeledList>
        </Section>
      </Window.Content>
    </Window>
  );
};
