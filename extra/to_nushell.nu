let nu_path = (which nu).path.0

let has_nu_path = (open /etc/shells | lines | any {|it| $it == $nu_path })

if not $has_nu_path {
    $nu_path | sudo tee -a /etc/shells
}

if ($env.SHELL | str ends-with "nu") {
    print "Nushell is already default shell!"
} else {
    sudo chsh -s $nu_path $env.USER
}