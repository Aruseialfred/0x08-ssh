$user_home = $facts['identity']['user'] ? {
  'root'  => '/root',
  default => "/home/${facts['identity']['user']}",
}

file { "${user_home}/.ssh":
  ensure => directory,
  mode   => '0700',
}

file { "${user_home}/.ssh/config":
  ensure  => file,
  mode    => '0600',
  content => "Host school\n    HostName 144.217.6.26\n    User alfreda\n    IdentityFile ~/.ssh/school\n    PasswordAuthentication no\n\nHost *\n    IdentityFile ~/.ssh/school\n    PasswordAuthentication no\n",
  require => File["${user_home}/.ssh"],
}
