import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iye_network/core/common/state/data_state.dart';
import 'package:iye_network/core/service/failure.dart';
import 'package:iye_network/core/service/network_api.dart';
import 'package:iye_network/features/payment/model/payment_model.dart';


class PaymentLinkCubit extends Cubit<DataState>{

  PaymentLinkCubit():super(DataInitial());

  Future<void> getPaymentLink() async {
    emit(DataLoading());
    final res= await DioApi().getPaymentLink();
    res.fold(
            (failure){
              emit(DataFailed(failure: Failure(msg: failure.msg)));
            },
            (paymentLinkDetails){
              emit(DataLoaded<PaymentModel>(data: paymentLinkDetails));
            }
    );
  }
}