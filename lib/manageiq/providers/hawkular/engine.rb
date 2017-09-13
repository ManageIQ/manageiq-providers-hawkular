module ManageIQ
  module Providers
    module Hawkular
      class Engine < ::Rails::Engine
        isolate_namespace ManageIQ::Providers::Hawkular

        initializer('hawkular.autoload') do |app|
          gem_root = File.expand_path('../../../..', __dir__)
          config.autoload_paths += Dir["#{gem_root}/{app,lib}/**/"]
        end
      end
    end
  end
end
