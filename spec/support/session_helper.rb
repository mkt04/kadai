module SessionHelper
  class << self
    def included(base)
      base.instance_eval do
        let(:session) { {} }

        before do
          session_double = instance_double(ActionDispatch::Request::Session, enabled?: true, loaded?: false)

          allow(session_double).to receive(:[]) do |key|
            session[key]
          end
          allow(session_double).to receive(:[]=) do |key, value|
            session[key] = value
          end

          allow(session_double).to receive(:delete) do |key|
            session.delete(key)
          end

          allow(session_double).to receive(:clear) do |_key|
            session.clear
          end

          allow(session_double).to receive(:fetch) do |key|
            session.fetch(key)
          end

          allow(session_double).to receive(:key?) do |key|
            session.key?(key)
          end

          allow_any_instance_of(ActionDispatch::Request) # rubocop:disable RSpec/AnyInstance
            .to receive(:session).and_return(session_double)
        end
      end
    end
  end
end
