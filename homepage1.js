// Seleção dos dias
const dias = document.querySelectorAll(".days span");

dias.forEach(dia => {

    if (dia.textContent.trim() !== "") {

        dia.addEventListener("click", () => {

            document.querySelectorAll(".days span")
                .forEach(item => item.classList.remove("selected"));

            dia.classList.add("selected");

            console.log("Data:", dia.textContent);
        });
    }
});

// Seleção dos horários
const horarios = document.querySelectorAll(".times button");

horarios.forEach(horario => {

    horario.addEventListener("click", () => {

        document.querySelectorAll(".times button")
            .forEach(btn => btn.classList.remove("active-time"));

        horario.classList.add("active-time");

        console.log("Horário:", horario.textContent);
    });
});

// Botão continuar
const botao = document.getElementById("continueBtn");

botao.addEventListener("click", () => {

    const data = document.querySelector(".days .selected");
    const horario = document.querySelector(".times .active-time");

    if (!data) {
        alert("Selecione uma data.");
        return;
    }

    if (!horario) {
        alert("Selecione um horário.");
        return;
    }

    alert(
        "Agendamento realizado!\n\n" +
        "Data: " + data.textContent + "\n" +
        "Horário: " + horario.textContent
    );
});
const monthYear = document.getElementById("monthYear");
const daysContainer = document.getElementById("days");

let currentDate = new Date();

function renderCalendar() {

    const year = currentDate.getFullYear();
    const month = currentDate.getMonth();

    const months = [
        "Janeiro", "Fevereiro", "Março", "Abril",
        "Maio", "Junho", "Julho", "Agosto",
        "Setembro", "Outubro", "Novembro", "Dezembro"
    ];

    monthYear.textContent = `${months[month]} ${year}`;

    daysContainer.innerHTML = "";

    const firstDay = new Date(year, month, 1).getDay();
    const lastDate = new Date(year, month + 1, 0).getDate();

    for (let i = 0; i < firstDay; i++) {
        daysContainer.innerHTML += "<span></span>";
    }

    for (let day = 1; day <= lastDate; day++) {

        const span = document.createElement("span");
        span.textContent = day;

        span.addEventListener("click", () => {

            document
                .querySelectorAll("#days span")
                .forEach(d => d.classList.remove("selected"));

            span.classList.add("selected");
        });

        daysContainer.appendChild(span);
    }
}

document.getElementById("prevMonth").addEventListener("click", () => {
    currentDate.setMonth(currentDate.getMonth() - 1);
    renderCalendar();
});

document.getElementById("nextMonth").addEventListener("click", () => {
    currentDate.setMonth(currentDate.getMonth() + 1);
    renderCalendar();
});

renderCalendar();