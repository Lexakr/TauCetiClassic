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

const SPREAD_TYPE_LABELS = {
  Airborne: 'Воздушно-капельный',
  Contact: 'Контактный',
  Blood: 'Через кровь',
  Remissive: 'Ремиссия',
};

export const IsolationCentrifuge = (props, context) => {
  const { act, data } = useBackend(context);
  const pathogens = data.pathogens || [];
  const { antibodies, busy, is_antibody_sample, sample_inserted } = data;
  return (
    <Window width={430} height={230}>
      <Window.Content scrollable>
        {!busy ? (
          sample_inserted ? (
            <Section
              title={is_antibody_sample ? 'Образец антител' : 'Образец крови'}
              buttons={
                <Button
                  content="Извлечь"
                  icon="eject"
                  disabled={!sample_inserted}
                  onClick={() => act('sample')}
                />
              }>
              <Button
                content="Распечатать отчёт"
                icon="print"
                mb="0.5em"
                disabled={!pathogens.length && !antibodies}
                onClick={() => act('print')}
              />
              <LabeledList>
                <LabeledList.Item label="Антитела">
                  {antibodies || 'Отсутствуют'}
                  {!!antibodies && (
                    <Button
                      ml="1em"
                      icon="eye-dropper"
                      tooltip="Изолировать антитела"
                      onClick={() => act('antibody')}
                    />
                  )}
                </LabeledList.Item>
                <LabeledList.Item label="Патогены">
                  {pathogens.length ? (
                    <Flex direction="column">
                      {pathogens.map((P) => (
                        <Flex.Item mb="0.5em" key={P.reference}>
                          {`${P.name} (${
                            SPREAD_TYPE_LABELS[P.spread_type] || P.spread_type
                          })`}
                          <Button
                            ml="1em"
                            icon="eye-dropper"
                            tooltip="Изолировать штамм"
                            onClick={() =>
                              act('isolate', {
                                index: P.reference,
                              })
                            }
                          />
                        </Flex.Item>
                      ))}
                    </Flex>
                  ) : (
                    'Отсутствуют'
                  )}
                </LabeledList.Item>
              </LabeledList>
            </Section>
          ) : (
            <Box color="average">Пробирка не обнаружена.</Box>
          )
        ) : (
          <NoticeBox info>{busy}</NoticeBox>
        )}
      </Window.Content>
    </Window>
  );
};
