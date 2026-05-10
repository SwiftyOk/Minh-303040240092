export default function MathQuizApp() {
  return (
    <div className="min-h-screen bg-gradient-to-b from-cyan-200 to-white flex items-center justify-center p-6">
      <div className="bg-white rounded-3xl shadow-2xl w-full max-w-5xl min-h-[700px] overflow-hidden border border-cyan-100">
        <AppContent />
      </div>
    </div>
  );
}

import React, { useMemo, useState, useEffect } from "react";
const User = () => <span className="text-3xl">👤</span>;
const Flame = () => <span className="text-2xl">🔥</span>;
const Lock = () => <span className="text-2xl">🔒</span>;
const Crown = () => <span className="text-3xl">🌼</span>;
const Glasses = () => <span className="text-3xl">🕶️</span>;
const Gift = () => <span className="text-3xl">🎁</span>;

function AppContent() {
  const [screen, setScreen] = useState("login");
  const [name, setName] = useState("");
  const [selectedSubject, setSelectedSubject] = useState("Toán");
  const [currentQuestion, setCurrentQuestion] = useState(0);
  const [score, setScore] = useState(0);
  const [selectedAnswer, setSelectedAnswer] = useState(null);
  const [showResult, setShowResult] = useState(false);
  const [startTime, setStartTime] = useState(null);
  const [finishTime, setFinishTime] = useState(null);
  const [reward, setReward] = useState(null);
  const [equippedItem, setEquippedItem] = useState(null);
  const [inventory, setInventory] = useState([]);
  const [showAvatarMenu, setShowAvatarMenu] = useState(false);

  const questions = useMemo(
    () => [
      {
        question: "Một con xúc xắc được tung 1 lần. Xác suất ra số chẵn là?",
        answers: ["1/6", "1/3", "1/2", "2/3"],
        correct: 2,
      },
      {
        question: "Rút ngẫu nhiên 1 lá bài từ bộ 52 lá. Xác suất rút được Át là?",
        answers: ["1/4", "1/13", "4/13", "1/52"],
        correct: 1,
      },
      {
        question: "Một hộp có 5 bi đỏ và 5 bi xanh. Xác suất lấy được bi đỏ là?",
        answers: ["1/10", "1/5", "1/2", "2/5"],
        correct: 2,
      },
      {
        question: "Tung đồng xu 1 lần. Xác suất ra mặt ngửa là?",
        answers: ["1", "1/2", "1/4", "0"],
        correct: 1,
      },
      {
        question: "Chọn ngẫu nhiên 1 số từ 1 đến 10. Xác suất chọn số nguyên tố là?",
        answers: ["1/2", "2/5", "3/5", "1/5"],
        correct: 1,
      },
      {
        question: "Một lớp có 20 nam và 20 nữ. Xác suất chọn được nữ là?",
        answers: ["1/4", "1/2", "3/4", "2/3"],
        correct: 1,
      },
      {
        question: "Tung 2 xúc xắc. Xác suất tổng bằng 7 là?",
        answers: ["1/6", "1/12", "1/18", "1/36"],
        correct: 0,
      },
      {
        question: "Rút 1 lá bài. Xác suất rút được lá cơ là?",
        answers: ["1/2", "1/3", "1/4", "1/13"],
        correct: 2,
      },
      {
        question: "Chọn ngẫu nhiên 1 ngày trong tuần. Xác suất là Chủ nhật?",
        answers: ["1/5", "1/6", "1/7", "1/8"],
        correct: 2,
      },
      {
        question: "Một hộp có 3 bi đỏ, 2 bi xanh. Xác suất lấy được bi xanh là?",
        answers: ["2/5", "3/5", "1/5", "4/5"],
        correct: 0,
      },
    ],
    []
  );

  const rewards = [
    {
      name: "Vòng hoa",
      icon: <Crown />,
    },
    {
      name: "Kính",
      icon: <Glasses />,
    },
  ];

  useEffect(() => {
    if (screen === "quiz") {
      setStartTime(Date.now());
    }
  }, [screen]);

  const nextQuestion = () => {
    if (selectedAnswer === questions[currentQuestion].correct) {
      setScore(score + 1);
    }

    if (currentQuestion + 1 < questions.length) {
      setCurrentQuestion(currentQuestion + 1);
      setSelectedAnswer(null);
      setShowResult(false);
    } else {
      setFinishTime(Date.now());
      const randomReward = rewards[Math.floor(Math.random() * rewards.length)];
      setReward(randomReward);
      setInventory((prev) => {
        const exists = prev.find((item) => item.name === randomReward.name);
        return exists ? prev : [...prev, randomReward];
      });
      setScreen("summary");
    }
  };

  const formatTime = () => {
    if (!startTime || !finishTime) return "0 giây";
    const seconds = Math.floor((finishTime - startTime) / 1000);
    return `${seconds} giây`;
  };

  if (screen === "login") {
    return (
      <div className="flex flex-col items-center justify-center h-[700px] gap-6 p-8">
        <div className="text-5xl font-black text-cyan-500">MathQuiz</div>
        <p className="text-gray-500 text-lg">Ứng dụng học tập vui nhộn</p>

        <div className="w-full max-w-md space-y-4">
          <input
            value={name}
            onChange={(e) => setName(e.target.value)}
            placeholder="Nhập tên người dùng"
            className="w-full border-2 border-cyan-200 rounded-2xl p-4 text-lg outline-none focus:border-cyan-500"
          />

          <button
            disabled={!name}
            onClick={() => setScreen("subjects")}
            className="w-full bg-cyan-500 hover:bg-cyan-600 transition text-white rounded-2xl py-4 text-lg font-bold disabled:opacity-50"
          >
            Bắt đầu
          </button>
        </div>
      </div>
    );
  }

  if (screen === "subjects") {
    return (
      <div className="p-8">
        <h1 className="text-4xl font-black text-cyan-600 mb-2">Chọn môn học</h1>
        <p className="text-gray-500 mb-8">Xin chào {name} 👋</p>

        <div className="grid grid-cols-2 gap-6 max-w-3xl">
          <button
            onClick={() => {
              setSelectedSubject("Toán");
              setScreen("home");
            }}
            className="bg-cyan-500 text-white rounded-3xl p-8 text-2xl font-bold hover:scale-105 transition"
          >
            Toán
          </button>

          <button
            disabled
            className="bg-gray-300 text-gray-500 rounded-3xl p-8 text-2xl font-bold cursor-not-allowed"
          >
            Vật lý
          </button>

          <button
            disabled
            className="bg-gray-300 text-gray-500 rounded-3xl p-8 text-2xl font-bold cursor-not-allowed"
          >
            Hoá
          </button>

          
        </div>

        
      </div>
    );
  }

  if (screen === "home") {
    return (
      <div className="h-[700px] flex flex-col">
        <div className="flex items-center justify-between p-6 border-b">
          <div>
            <h1 className="text-3xl font-black text-cyan-500">MathQuiz</h1>
            <p className="text-gray-500">Môn: {selectedSubject}</p>
          </div>

          <div className="flex items-center gap-4 relative">
            <div className="flex items-center gap-2 bg-orange-100 text-orange-700 px-4 py-2 rounded-full font-bold">
              <Flame />
              29 ngày học
            </div>

            <button
              onClick={() => setShowAvatarMenu(!showAvatarMenu)}
              className="w-14 h-14 rounded-full bg-gray-200 flex items-center justify-center relative"
            >
              <User />

              {equippedItem === "Vòng hoa" && (
                <div className="absolute -top-4">
                  <Crown />
                </div>
              )}

              {equippedItem === "Kính" && (
                <div className="absolute top-4">
                  <Glasses />
                </div>
              )}
            </button>

            {showAvatarMenu && (
              <div className="absolute top-20 right-0 bg-white shadow-xl rounded-2xl p-4 w-52 border z-50">
                <p className="font-bold mb-2">Avatar của {name}</p>
                <p className="text-sm text-gray-500 mb-3">
                  Trang bị hiện tại: {equippedItem || "Chưa có"}
                </p>

                <div className="space-y-2">
                  <p className="font-semibold text-sm">Kho đồ</p>

                  {inventory.length === 0 && (
                    <p className="text-xs text-gray-400">Chưa có vật phẩm</p>
                  )}

                  {inventory.map((item, index) => (
                    <button
                      key={index}
                      onClick={() => {
                        setEquippedItem(item.name);
                        setShowAvatarMenu(false);
                      }}
                      className="w-full flex items-center justify-between bg-gray-100 hover:bg-cyan-100 transition rounded-xl p-2"
                    >
                      <span>{item.name}</span>
                      <span>{item.icon}</span>
                    </button>
                  ))}
                </div>
              </div>
            )}
          </div>
        </div>

        <div className="flex-1 flex flex-col items-center justify-center gap-8">
          <h2 className="text-4xl font-black text-gray-800">Chọn ải</h2>

          <div className="grid grid-cols-3 gap-8">
            <button
              onClick={() => {
                setCurrentQuestion(0);
                setScore(0);
                setSelectedAnswer(null);
                setShowResult(false);
                setScreen("quiz");
              }}
              className="w-44 h-44 bg-cyan-500 rounded-3xl text-white shadow-xl hover:scale-105 transition flex flex-col items-center justify-center"
            >
              <div className="text-5xl font-black">1</div>
              <div className="font-semibold mt-2">Xác suất thống kê</div>
            </button>

            <div className="w-44 h-44 bg-gray-300 rounded-3xl text-gray-500 shadow-xl flex flex-col items-center justify-center">
              <Lock className="mb-3" />
              <div className="text-5xl font-black">2</div>
              <div className="text-sm mt-2">Đang phát triển</div>
            </div>

            <div className="w-44 h-44 bg-gray-300 rounded-3xl text-gray-500 shadow-xl flex flex-col items-center justify-center">
              <Lock className="mb-3" />
              <div className="text-5xl font-black">3</div>
              <div className="text-sm mt-2">Đang phát triển</div>
            </div>
          </div>
        </div>
      </div>
    );
  }

  if (screen === "quiz") {
    const q = questions[currentQuestion];

    return (
      <div className="h-[700px] flex flex-col p-8">
        <div className="flex items-center justify-between mb-8">
          <div>
            <h2 className="text-3xl font-black text-cyan-500">
              Ải 1 - Xác suất thống kê
            </h2>
            <p className="text-gray-500">
              Câu {currentQuestion + 1}/{questions.length}
            </p>
          </div>

          <div className="font-bold text-lg text-green-600">
            Điểm: {score}
          </div>
        </div>

        <div key={currentQuestion} className="bg-cyan-50 rounded-3xl p-8 shadow-lg flex-1 flex flex-col justify-center animate-[fadeIn_0.35s_ease-out]">
          <h3 className="text-3xl font-bold text-gray-800 mb-10">
            {q.question}
          </h3>

          <div className="grid grid-cols-2 gap-5">
            {q.answers.map((answer, index) => {
              let style = "bg-white hover:bg-cyan-100";

              if (showResult) {
                if (index === q.correct) {
                  style = "bg-green-300";
                } else if (index === selectedAnswer) {
                  style = "bg-red-300";
                }
              }

              return (
                <button
                  key={index}
                  disabled={showResult}
                  onClick={() => {
                    setSelectedAnswer(index);
                    setShowResult(true);
                  }}
                  className={`rounded-2xl p-6 text-xl font-bold transition ${style}`}
                >
                  {answer}
                </button>
              );
            })}
          </div>

          {showResult && (
            <div className="mt-8 text-center">
              <div
                className={`text-2xl font-black mb-4 ${
                  selectedAnswer === q.correct
                    ? "text-green-600"
                    : "text-red-600"
                }`}
              >
                {selectedAnswer === q.correct
                  ? "Chính xác! 🎉"
                  : "Sai rồi 😢"}
              </div>

              <button
                onClick={nextQuestion}
                className="bg-cyan-500 hover:bg-cyan-600 text-white px-8 py-4 rounded-2xl font-bold text-lg"
              >
                {currentQuestion + 1 === questions.length
                  ? "Xem kết quả"
                  : "Câu tiếp theo"}
              </button>
            </div>
          )}
        </div>
      </div>
    );
  }

  if (screen === "summary") {
    return (
      <div className="h-[700px] flex flex-col items-center justify-center p-8 text-center">
        <div className="bg-white rounded-3xl shadow-2xl p-10 max-w-2xl w-full border">
          <h1 className="text-5xl font-black text-cyan-500 mb-4">
            Hoàn thành!
          </h1>

          <p className="text-2xl font-bold text-gray-700 mb-2">
            Điểm số: {score}/{questions.length}
          </p>

          <p className="text-lg text-gray-500 mb-8">
            Thời gian hoàn thành: {formatTime()}
          </p>

          <div className="bg-yellow-50 border-2 border-yellow-200 rounded-3xl p-8 mb-8">
            <div className="flex items-center justify-center mb-4">
              <Gift className="w-12 h-12 text-yellow-500" />
            </div>

            <h2 className="text-3xl font-black text-yellow-700 mb-4">
              Rương thưởng
            </h2>

            <div className="flex justify-center mb-4">{reward?.icon}</div>

            <p className="text-2xl font-bold text-gray-700">
              Bạn nhận được: {reward?.name}
            </p>
          </div>

          <div className="flex gap-4 justify-center">
            <button
              onClick={() => {
                setEquippedItem(reward?.name);
                setScreen("home");
              }}
              className="bg-green-500 hover:bg-green-600 text-white px-8 py-4 rounded-2xl font-bold text-lg"
            >
              Trang bị ngay
            </button>

            <button
              onClick={() => setScreen("home")}
              className="bg-gray-200 hover:bg-gray-300 px-8 py-4 rounded-2xl font-bold text-lg"
            >
              Trở về màn hình chính
            </button>
          </div>
        </div>
      </div>
    );
  }
}
