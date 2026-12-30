import { map } from 'common/collections';
import { useBackend } from '../backend';
import { Button, Flex, LabeledList, NoticeBox, Section } from '../components';
import { Window } from '../layouts';

export const SmartFridge = (props, context) => {
  const { act, data } = useBackend(context);
  const contents = data.contents || {};
  const { locked, secure } = data;
  return (
    <Window width={520} height={640}>
      <Window.Content scrollable>
        {!!secure && (
          <NoticeBox>
            {locked === -1
              ? "Защ.щ ДОС_** //):безоп_нт.diag=>##'or 1=1'%($..."
              : 'Защищённый доступ: пожалуйста, приготовьте вашу ID-карту.'}
          </NoticeBox>
        )}
        <Section title="Хранилище">
          {contents.length ? (
            <LabeledList>
              {contents.map((item) => (
                <LabeledList.Item label="Выдать" key={item.vend}>
                  <Flex align="center" justify="space-between">
                    <Flex.Item width="25%">
                      <Button
                        content="x1"
                        icon="circle-down"
                        onClick={() =>
                          act('vend', {
                            index: item.vend,
                            amount: 1,
                          })
                        }
                      />
                      {item.quantity > 5 && (
                        <Button
                          content="x5"
                          icon="circle-down"
                          onClick={() =>
                            act('vend', {
                              index: item.vend,
                              amount: 5,
                            })
                          }
                        />
                      )}
                      {item.quantity > 10 && (
                        <Button
                          content="x10"
                          icon="circle-down"
                          onClick={() =>
                            act('vend', {
                              index: item.vend,
                              amount: 10,
                            })
                          }
                        />
                      )}
                      {item.quantity > 25 && (
                        <Button
                          content="x25"
                          icon="circle-down"
                          onClick={() =>
                            act('vend', {
                              index: item.vend,
                              amount: 25,
                            })
                          }
                        />
                      )}
                      {item.quantity > 1 && (
                        <Button
                          content="Все"
                          icon="circle-down"
                          onClick={() =>
                            act('vend', {
                              index: item.vend,
                              amount: item.quantity,
                            })
                          }
                        />
                      )}
                    </Flex.Item>
                    <Flex.Item>{item.display_name}</Flex.Item>
                    <Flex.Item italic width="22%" textAlign="right">
                      {`${item.quantity} в наличии`}
                    </Flex.Item>
                  </Flex>
                  <LabeledList.Divider />
                </LabeledList.Item>
              ))}
            </LabeledList>
          ) : (
            'Хранилище пусто.'
          )}
        </Section>
      </Window.Content>
    </Window>
  );
};
