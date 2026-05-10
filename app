import { useState } from "react";

export default function MathQuestDemo() {
  const [screen, setScreen] = useState("login");
  const [completedStage, setCompletedStage] = useState(false);
  const [openedChest, setOpenedChest] = useState(false);

  if (screen === "login") {
    return (
      <div className="min-h-screen bg-gradient-to-b from-blue-100 to-white flex items-center justify-center p-6">
        <div className="bg-white rounded-3xl shadow-2xl p-10 w-full max-w-md text-center space-y-6">
          <div className="space-y-2">
            <h1 className="text-4xl font-bold">MathQuest</h1>
            <p className="text-gray-600">
              Học toán theo phong cách game hóa
            </p>
          </div>

          <input
            type="text"
            placeholder="Nhập tên người chơi"
            className="border rounded-2xl px-4 py-3 w-full"
          />

          <button
            onClick={() => setScreen("home")}
            className="w-full bg-black text-white py-3 rounded-2xl text-lg"
          >
            Bắt đầu
          </button>
        </div>
      </div>
    );
  }

  if (screen === "stage") {
    return (
      <div className="min-h-screen bg-gray-100 flex items-center justify-center p-6">
        <div className="bg-white rounded-3xl shadow-2xl p-8 max-w-2xl w-full space-y-6">
          <div>
            <h1 className="text-3xl font-bold">Ải 1 - Xác suất cơ bản</h1>
            <p className="text-gray-600 mt-1">
              Trả lời đúng để nhận phần thưởng.
            </p>
          </div>

          <div className="bg-gray-50 rounded-2xl p-5 space-y-5">
            <p className="font-medium text-lg">
              Một hộp có 3 viên bi đỏ và 2 viên bi xanh. Lấy ngẫu nhiên 1
              viên bi. Xác suất lấy được bi đỏ là bao nhiêu?
            </p>

            <div className="grid grid-cols-2 gap-3">
              <button className="border rounded-xl p-3 hover:bg-gray-100">
                A. 2/5
              </button>

              <button
                onClick={() => {
                  setCompletedStage(true);
                  setScreen("result");
                }}
                className="border rounded-xl p-3 hover:bg-green-100"
              >
                B. 3/5
              </button>

              <button className="border rounded-xl p-3 hover:bg-gray-100">
                C. 1/2
              </button>

              <button className="border rounded-xl p-3 hover:bg-gray-100">
                D. 5/3
              </button>
            </div>
          </div>
        </div>
      </div>
    );
  }

  if (screen === "result") {
    return (
      <div className="min-h-screen bg-gray-100 flex items-center justify-center p-6">
        <div className="bg-white rounded-3xl shadow-2xl p-10 max-w-xl w-full text-center space-y-6">
          <div className="space-y-2">
            <h1 className="text-4xl font-bold text-green-600">
              🎉 Hoàn thành!
            </h1>

            <p className="text-gray-600 text-lg">
              Bạn đã vượt qua Ải 1
            </p>
          </div>

          <div className="bg-gray-100 rounded-2xl p-5">
            <p className="text-lg font-semibold">⏱ Thời gian hoàn thành</p>
            <p className="text-3xl font-bold mt-2">00:24</p>
          </div>

          {!openedChest ? (
            <button
              onClick={() => setOpenedChest(true)}
              className="bg-yellow-400 hover:scale-105 transition px-6 py-4 rounded-2xl text-xl font-bold"
            >
              🎁 Mở rương thưởng
            </button>
          ) : (
            <div className="bg-yellow-50 rounded-3xl p-6 flex flex-col items-center space-y-4">
              <div className="text-7xl">🙂</div>

              <div>
                <p className="font-bold text-2xl">
                  Nhận được vật phẩm mới!
                </p>

                <div className="inline-block bg-pink-200 px-5 py-3 rounded-full mt-3 font-medium text-lg">
                  🌸 Vòng hoa mùa xuân
                </div>
              </div>

              <button
                onClick={() => setScreen("home")}
                className="mt-4 bg-black text-white px-6 py-3 rounded-2xl font-semibold"
              >
                Quay lại màn hình chính
              </button>
            </div>
          )}
        </div>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gray-100 p-6 font-sans">
      <div className="max-w-5xl mx-auto space-y-6">
        <div className="bg-white rounded-3xl shadow-xl p-6 flex justify-between items-center">
          <div>
            <h1 className="text-3xl font-bold">MathQuest</h1>
            <p className="text-gray-600">Chào mừng quay trở lại!</p>
          </div>

          <div className="flex items-center gap-3">
            <div className="bg-yellow-100 px-5 py-3 rounded-2xl text-center">
              <p className="font-bold">🔥 Daily Bonus</p>
              <p className="text-sm">Chuỗi: 5 ngày</p>
            </div>

            <button className="bg-yellow-400 px-4 py-3 rounded-2xl font-semibold hover:scale-105 transition">
              Nhận rương
            </button>
          </div>
        </div>

        <div className="bg-white rounded-3xl shadow-xl p-6 space-y-6">
          <div>
            <h2 className="text-2xl font-bold mb-2">Chọn ải</h2>
            <p className="text-gray-600">
              Hoàn thành bài học để mở rương thưởng.
            </p>
          </div>

          <div className="grid md:grid-cols-3 gap-4">
            <button
              onClick={() => setScreen("stage")}
              className="bg-green-100 rounded-2xl p-5 text-left border-2 border-green-300 hover:scale-[1.02] transition"
            >
              <div className="flex items-center justify-between">
                <p className="font-bold text-lg">Ải 1</p>

                {completedStage && (
                  <span className="bg-green-500 text-white text-xs px-3 py-1 rounded-full">
                    Đã hoàn thành
                  </span>
                )}
              </div>

              <p className="text-sm text-gray-600 mt-2">
                Xác suất cơ bản
              </p>
            </button>

            <button className="bg-gray-100 rounded-2xl p-5 text-left opacity-60">
              <p className="font-bold text-lg">Ải 2</p>
              <p className="text-sm text-gray-600">Đang phát triển</p>
            </button>

            <button className="bg-gray-100 rounded-2xl p-5 text-left opacity-60">
              <p className="font-bold text-lg">Ải 3</p>
              <p className="text-sm text-gray-600">Đang phát triển</p>
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
