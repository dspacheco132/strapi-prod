export default {
  routes: [
    {
      method: 'GET',
      path: '/testimonials',
      handler: 'testimonial.find',
    },
    {
      method: 'GET',
      path: '/testimonials/:id',
      handler: 'testimonial.findOne',
    },
    {
      method: 'POST',
      path: '/testimonials',
      handler: 'testimonial.create',
    },
    {
      method: 'PUT',
      path: '/testimonials/:id',
      handler: 'testimonial.update',
    },
    {
      method: 'DELETE',
      path: '/testimonials/:id',
      handler: 'testimonial.delete',
    },
  ],
}; 