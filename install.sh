
if ! grep -q "bash_settings\.sh" $HOME/.bashrc; then

	echo "Appending bash_settings.sh to ~/.bashrc..."
	echo ". $(pwd)/bash_settings.sh" >>$HOME/.bashrc
fi

#setup basic git prompt

if !grep -q "git-prompt\.sh" $HOME/.bashrc; then

	echo "Appending git-prompt.sh to ~/F.bashrc..."
	echo ". $(pwd)/git-prompt.sh" >>$HOME/.bashrc
fi

#configure zsh