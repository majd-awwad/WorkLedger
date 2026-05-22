import 'package:flutter_test/flutter_test.dart';
import 'package:workledger/core/constants/app_enums.dart';
import 'package:workledger/features/finance/domain/balance_calculator.dart';

void main() {
  const calculator = BalanceCalculator();

  test('calculates per-currency balances', () {
    final items = [
      const BalanceLineItem(
        type: TransactionType.salary,
        amountMinor: 10000,
        currency: 'USD',
      ),
      const BalanceLineItem(
        type: TransactionType.bonus,
        amountMinor: 5000,
        currency: 'USD',
      ),
      const BalanceLineItem(
        type: TransactionType.advance,
        amountMinor: 3000,
        currency: 'USD',
      ),
      const BalanceLineItem(
        type: TransactionType.transport,
        amountMinor: 2000,
        currency: 'EUR',
      ),
    ];

    final result = calculator.calculateByCurrency(items);

    final usd = result['USD'];
    final eur = result['EUR'];

    expect(usd, isNotNull);
    expect(usd!.earningsMinor, 15000);
    expect(usd.deductionsMinor, 3000);
    expect(usd.netBalanceMinor, 12000);

    expect(eur, isNotNull);
    expect(eur!.earningsMinor, 0);
    expect(eur.deductionsMinor, 2000);
    expect(eur.netBalanceMinor, -2000);
  });

  test('throws on negative amounts', () {
    final items = [
      const BalanceLineItem(
        type: TransactionType.salary,
        amountMinor: -1,
        currency: 'USD',
      ),
    ];

    expect(
      () => calculator.calculateByCurrency(items),
      throwsArgumentError,
    );
  });
}
