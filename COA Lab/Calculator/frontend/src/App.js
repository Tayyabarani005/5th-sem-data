import React, { useState, useEffect } from "react";
import axios from "axios";

export default function App() {
  const [display, setDisplay] = useState("");
  const [result, setResult] = useState("");
  const [table, setTable] = useState([]);

  //  MODE STATE
  const [mode, setMode] = useState("auto");

  const backendOpMap = {
    "x²": "s",
    "√": "r",
    "ln": "l",
    "sin": "n",
    "cos": "c",
    "tan": "t",
    "e": "e",
    "fac": "f",
    "asin": "i",
    "acos": "j",
    "atan": "k",
    "log": "g",
  };

  // HANDLE BUTTON INPUT
  const handleClick = (b) => {
    if (b === "Table") {
      generateTable();
      return;
    }
    setDisplay((prev) => prev + b);
    setResult("");
    setTable([]);
  };

  const clearOne = () => {
    setDisplay((prev) => prev.slice(0, -1));
    setResult("");
    setTable([]);
  };

  const fullClear = () => {
    setDisplay("");
    setResult("");
    setTable([]);
  };

  // TABLE
  const generateTable = () => {
    if (!display || isNaN(display)) {
      setResult("Enter a valid number first");
      setTable([]);
      return;
    }
    const num = Number(display);
    const tbl = [];
    for (let i = 1; i <= 10; i++) {
      tbl.push(`${num} × ${i} = ${num * i}`);
    }
    setTable(tbl);
    setResult("");
  };

  // ✅ CALCULATE
  const calculate = async () => {
    try {
      const match = display.match(/(-?\d+(\.\d+)?)([+\-*/a-z]+)?(-?\d+(\.\d+)?)?/i);
      if (!match) return setResult("Invalid");

      let [, a, , opDisplay, b] = match;
      if (!opDisplay) return setResult("Missing op");

      const op = backendOpMap[opDisplay] || opDisplay;

     

      // send numeric values AND raw strings for robust server-side detection
    const res = await axios.post("http://localhost:5000/calculate", {
  a: Number(a),
  b: b ? Number(b) : 0,
  aStr: a,
  bStr: b ? b : "",
  op,
  mode   // <-- send only selected mode
});

      // If server returned multiline table we set table; else show result
      if (typeof res.data.result === "string" && res.data.result.includes("\n")) {
        setTable(res.data.result.split("\n"));
        setResult("");
      } else {
        setResult(res.data.result);
        setTable([]);
      }
    } catch (err) {
      console.error(err);
      setResult("Error");
    }
  };

  // KEYBOARD INPUT
  useEffect(() => {
    const handleKey = (e) => {
      if ((e.key >= "0" && e.key <= "9") || "+-*/.".includes(e.key)) {
        setDisplay((prev) => prev + e.key);
      } else if (e.key === "Enter") {
        calculate();
      } else if (e.key === "Backspace") {
        clearOne();
      } else if (e.key === "Escape") {
        fullClear();
      }
    };
    window.addEventListener("keydown", handleKey);
    return () => window.removeEventListener("keydown", handleKey);
  }, [display, mode]);

  const buttons = [
    "7", "8", "9", "/", "s",
    "4", "5", "6", "*", "r",
    "1", "2", "3", "-", "ln",
    "0", ".", "+", "e", "=",
    "asin", "acos", "atan", "log",
    "sin", "cos", "tan", "fac", "Table",
    "C", "AC"
  ];

  return (
    <div className="min-h-screen flex flex-col items-center justify-center bg-gradient-to-br from-black via-purple-900 to-indigo-900 text-white px-4 py-8">
      <h1 className="text-5xl font-extrabold mb-10 tracking-wider text-cyan-400 drop-shadow-lg animate-pulse">
        🌌 Scientific MIPS Calculator
      </h1>

      <div className="relative w-full max-w-md">
        <div className="absolute -inset-1 bg-gradient-to-r from-pink-500 via-purple-600 to-indigo-500 rounded-3xl blur-2xl opacity-30 animate-pulse"></div>

        <div className="relative bg-gray-900/95 backdrop-blur-xl p-8 rounded-3xl shadow-2xl border border-purple-700 z-10">

          {/* ✅ MODE BUTTONS */}
          <div className="flex justify-between mb-4">
            {["auto", "int", "float", "double"].map((m) => (
              <button
                key={m}
                onClick={() => setMode(m)}
                className={`flex-1 mx-1 py-2 rounded-xl font-bold ${
                  mode === m ? "bg-green-500 text-black" : "bg-gray-700"
                }`}
              >
                {m.toUpperCase()}
              </button>
            ))}
          </div>

          <div className="mb-6 relative">
            <input
              type="text"
              value={display}
              readOnly
              className="w-full text-right text-3xl bg-gray-800 p-6 rounded-xl outline-none font-mono text-purple-50 shadow-inner tracking-wide"
              placeholder="0"
            />
            {result && display.length > 0 && (
              <div className="absolute right-4 bottom-0 text-3xl text-green-400 font-bold animate-pulse">
                = {result}
              </div>
            )}
          </div>

          {table.length > 0 && (
            <div className="bg-gray-800 rounded-xl p-4 mb-4 text-lg font-mono border border-purple-600 shadow-inner">
              {table.map((line, i) => (
                <div key={i}>{line}</div>
              ))}
            </div>
          )}

          <div className="grid grid-cols-5 gap-4">
            {buttons.map((b) => (
              <button
                key={b}
                onClick={() => {
                  if (b === "C") clearOne();
                  else if (b === "AC") fullClear();
                  else if (b === "=") calculate();
                  else handleClick(b);
                }}
                className={`py-4 rounded-xl text-lg font-bold transition-transform transform hover:scale-110 shadow-xl ${
                  b === "="
                    ? "bg-gradient-to-tr from-green-400 to-green-500 text-black"
                    : b === "C" || b === "AC"
                    ? "bg-gradient-to-tr from-red-400 to-red-500 text-black"
                    : ["x²","√","ln","sin","cos","tan","e","fac","Table"].includes(b)
                    ? "bg-gradient-to-tr from-yellow-400 to-yellow-500 text-black"
                    : "bg-gradient-to-tr from-purple-600 to-purple-700"
                }`}
              >
                {b}
              </button>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
