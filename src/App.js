
import './App.css';
import propellerLogo from './propeller-logo.svg';

function App() {
  return (
    <div className="App">
      <header className="App-header">
        <a
          href="https://www.propelleraero.com/dirtmate/"
          target="_blank"
          rel="noopener noreferrer"
        >
          <img
            src={propellerLogo}
            className="App-logo"
            alt="Propeller Aero"
          />
        </a>
      </header>
    </div>
  );
}

export default App;
