import { useBackend } from '../backend';
import {
  Box,
  Button,
  Flex,
  LabeledList,
  NoticeBox,
  Section,
} from '../components';
import { Window } from '../layouts';
import { translateSpeciesList } from './common/Species';

export const DiseaseSplicer = (props, context) => {
  const { act, data } = useBackend(context);
  const effects = data.effects || [];
  const {
    affected_species,
    busy,
    buffer,
    can_splice,
    dish_inserted,
    info,
    species_buffer,
  } = data;
  return (
    <Window width={480} height={420}>
      {!busy ? (
        <Window.Content scrollable>
          <Section
            title="Чашка с вирусом"
            buttons={
              <Button
                content="Извлечь"
                icon="eject"
                disabled={!dish_inserted}
                onClick={() => act('eject')}
              />
            }>
            {dish_inserted && effects.length ? (
              <Box>
                <NoticeBox>
                  ВНИМАНИЕ: извлечение генома уничтожит вирусный образец.
                </NoticeBox>
                <LabeledList>
                  <LabeledList.Item label="Симптомы">
                    <Flex direction="column">
                      {effects.map((E) => (
                        <Flex.Item mb="0.5em" key={E.reference}>
                          {E.stage + '. ' + E.name}
                          <Button
                            ml="1em"
                            icon="arrow-right-arrow-left"
                            tooltip="Извлечь геном"
                            onClick={() =>
                              act('grab', {
                                index: E.reference,
                              })
                            }
                          />
                        </Flex.Item>
                      ))}
                    </Flex>
                  </LabeledList.Item>
                  <LabeledList.Item label="Поражаемые виды">
                    {translateSpeciesList(affected_species)}
                    <Button
                      ml="1em"
                      icon="arrow-right-arrow-left"
                      tooltip="Извлечь геном"
                      onClick={() => act('affected_species')}
                    />
                  </LabeledList.Item>
                </LabeledList>
              </Box>
            ) : (
              <Box color="average">
                {dish_inserted
                  ? info || 'Вирус не обнаружен.'
                  : info || 'Чашка не загружена.'}
              </Box>
            )}
          </Section>
          <Section title="Хранилище">
            <LabeledList>
              <LabeledList.Item label="Буфер памяти">
                {buffer
                  ? buffer.name
                  : species_buffer
                    ? translateSpeciesList(species_buffer)
                    : 'Пусто'}
              </LabeledList.Item>
            </LabeledList>
            <Button
              mr="0.5em"
              mt="0.5em"
              icon="floppy-disk"
              content="Сохранить на дискету"
              disabled={!buffer && !species_buffer}
              onClick={() => act('disk')}
            />
            <Button
              mt="0.5em"
              icon="pencil"
              content="Встроить в образец"
              disabled={(!buffer && !species_buffer) || !dish_inserted}
              onClick={() => act('splice')}
            />
          </Section>
        </Window.Content>
      ) : (
        <Window.Content>
          <NoticeBox info>{busy}</NoticeBox>
        </Window.Content>
      )}
    </Window>
  );
};
