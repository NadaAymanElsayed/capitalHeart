import 'package:equatable/equatable.dart';

import '../../../domian/entities/testimonial.dart';

abstract class TestimonialState extends Equatable {
  const TestimonialState();

  @override
  List<Object> get props => [];
}

class TestimonialInitial extends TestimonialState {}

class TestimonialLoaded extends TestimonialState {
  final List<Testimonial> testimonials;

  const TestimonialLoaded(this.testimonials);

  @override
  List<Object> get props => [testimonials];
}