control 'Postfix service config' do
  describe file("/etc/postfix/main.cf") do
    its('content') { should match /^relayhost = \[smtp.umn.edu\]:587/ }
    its('content') { should match /^smtp_use_tls = yes/ }
    its('content') { should match /^smtp_sasl_auth_enable = no/ }
  end

  describe service('postfix') do
    it { should be_enabled }
    it { should be_running }
  end
end
