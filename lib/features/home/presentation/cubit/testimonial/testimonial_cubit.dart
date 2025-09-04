import 'package:capital_heart/features/home/presentation/cubit/testimonial/testimonial_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constant/assets/assets.dart';
import '../../../domian/entities/testimonial.dart';

class TestimonialCubit extends Cubit<TestimonialState> {
  TestimonialCubit() : super(TestimonialInitial()) {
    loadTestimonials();
  }

  void loadTestimonials() {
    emit(TestimonialLoaded([
      Testimonial(
        imagePath: AppAssets.doctest1,
        testimonial:
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore.',
        name: 'LARAINE FLEMMING',
        role: 'CBR',
      ),
      Testimonial(
        imagePath: AppAssets.doctest2,
        testimonial:
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore.',
        name: 'HERBIE HAYNES',
        role: 'Valve Prolapse Repair',
      ),
      Testimonial(
        imagePath: AppAssets.doctest3,
        testimonial:
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore.',
        name: 'WILLIAM SMITH',
        role: 'TMR',
      ),
      Testimonial(
        imagePath: AppAssets.doctest4,
        testimonial:
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore.',
        name: 'ELLEN NORTON',
        role: 'Pacemaker implantation',
      ),
    ]));
  }
}
