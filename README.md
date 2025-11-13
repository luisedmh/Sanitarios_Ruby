# Sanitarios

Sanitarios es una gema Ruby que implementa un Lenguaje de Dominio Específico (DSL) interno
para la gestión de servicios sanitarios, centrado en los servicios de atención quirúrgica.

## Installation

Para usar la gema desde el repositorio de la práctica, clónala e instala las dependencias:

```bash
git clone https://github.com/ULL-ESIT-LPP-2526/07-dsl-luis-martin-alu0101631134.git
cd 07-DSL-alu0101631134
bundle install
```

También puedes incluirla directamente en otro proyecto añadiendo esta línea al Gemfile:
```bash
gem "sanitarios", git: "https://github.com/ULL-ESIT-LPP-2526/07-dsl-luis-martin-alu0101631134.git"
```
## Usage

```markdown
Ejemplo básico de uso:
```
```ruby
require "sanitarios"

Sanitarios.definir_servicio :cirugia_general do
  quirofano :principal, clase: :B, iso: 6
  cirujano "Dr. García"
  anestesista "Dra. Pérez"
end
```
## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake test` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/sanitarios. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/[USERNAME]/sanitarios/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the Sanitarios project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/[USERNAME]/sanitarios/blob/main/CODE_OF_CONDUCT.md).
