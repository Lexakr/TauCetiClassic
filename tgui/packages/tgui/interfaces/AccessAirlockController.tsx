import {
  AirlockControllerBase,
  DoorStatus,
  DoorOpen,
} from './common/AirlockControllerBase';

import { Button, Table } from '../components';

import { useBackend } from '../backend';

type Data = {
  exteriorStatus: DoorStatus;
  interiorStatus: DoorStatus;
  processing: boolean;
};

export const AccessAirlockController = (_, context) => {
  const { data, act } = useBackend<Data>(context);
  const { exteriorStatus, interiorStatus, processing } = data;

  return (
    <AirlockControllerBase
      width={430}
      height={200}
      statusItems={[
        {
          title: 'Внешняя дверь',
          children:
            exteriorStatus.state === DoorOpen.Closed
              ? 'Заблокирована'
              : 'Открыта',
        },
        {
          title: 'Внутренняя дверь',
          children:
            interiorStatus.state === DoorOpen.Closed
              ? 'Заблокирована'
              : 'Открыта',
        },
      ]}>
      <Table>
        <Table.Row>
          <Table.Cell width="50%">
            {exteriorStatus.state === DoorOpen.Open ? (
              <Button
                fluid
                icon="warning"
                content="Заблокировать внешнюю"
                disabled={processing}
                onClick={() => act('forceExterior')}
              />
            ) : (
              <Button
                fluid
                icon="step-backward"
                content="Цикл наружу"
                disabled={processing}
                onClick={() => act('cycleExterior')}
              />
            )}
          </Table.Cell>
          <Table.Cell>
            {interiorStatus.state === DoorOpen.Open ? (
              <Button
                fluid
                icon="warning"
                content="Заблокировать внутреннюю"
                disabled={processing}
                onClick={() => act('forceInterior')}
              />
            ) : (
              <Button
                fluid
                icon="step-forward"
                content="Цикл внутрь"
                disabled={processing}
                onClick={() => act('cycleInterior')}
              />
            )}
          </Table.Cell>
        </Table.Row>
      </Table>
    </AirlockControllerBase>
  );
};
