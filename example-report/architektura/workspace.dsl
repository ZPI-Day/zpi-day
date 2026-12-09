workspace "OKAP" "Architektura systemu OKAP (przykładowy, fikcyjny system z raportu ZPI-Day)." {

    !identifiers hierarchical

    model {
        student = person "Student" "Zajmuje miejsce w kolejce i śledzi prognozę czasu oczekiwania."
        pracownik = person "Pracownik dziekanatu" "Wywołuje kolejne osoby i dopisuje osoby bez aplikacji."
        kierownik = person "Kierownik dziekanatu" "Planuje obsadę stanowisk."

        sso = softwareSystem "Uczelniane SSO" "Uwierzytelnianie kontem uczelnianym." "Zewnętrzny"
        push = softwareSystem "Usługa Web Push" "Dostarcza powiadomienia push do przeglądarek." "Zewnętrzny"

        okap = softwareSystem "OKAP" "Zdalna kolejka z prognozą czasu oczekiwania." {
            pwa = container "Aplikacja studenta" "Zajmowanie miejsca w kolejce, prognoza godziny obsługi." "React, TypeScript, PWA" "Przeglądarka"
            panel = container "Panel pracownika" "Wywoływanie osób, przekierowania, raport obsady." "React, TypeScript" "Przeglądarka"
            ekran = container "Ekran w poczekalni" "Wyświetla aktualnie wywoływane numery." "React, tryb kiosk" "Przeglądarka"
            api = container "API" "Logika kolejki, uwierzytelnianie, powiadomienia." "Python, FastAPI"
            prognozy = container "Usługa prognoz" "Co 5 minut prognozuje natężenie ruchu i czas oczekiwania." "Python, Prophet"
            redis = container "Stan kolejki" "Bieżąca kolejka i prognozy, kanał pub/sub." "Redis" "Baza danych"
            db = container "Baza danych" "Historia wizyt, kategorie spraw, kalendarz akademicki." "PostgreSQL" "Baza danych"
        }

        student -> okap.pwa "Zajmuje miejsce w kolejce" "HTTPS"
        student -> okap.ekran "Sprawdza wywołania"
        pracownik -> okap.panel "Obsługuje kolejkę" "HTTPS"
        kierownik -> okap.panel "Przegląda rekomendacje obsady" "HTTPS"

        okap.pwa -> okap.api "Wywołuje" "JSON/HTTPS"
        okap.panel -> okap.api "Wywołuje" "JSON/HTTPS, WebSocket"
        okap.ekran -> okap.api "Subskrybuje wywołania" "WebSocket"

        okap.api -> sso "Uwierzytelnia użytkowników" "OAuth2/OIDC"
        okap.api -> push "Wysyła powiadomienia" "Web Push"
        push -> student "Powiadamia o zbliżającym się wywołaniu"

        okap.api -> okap.redis "Odczytuje i zapisuje stan kolejki" "RESP"
        okap.api -> okap.db "Zapisuje wizyty" "SQL"
        okap.prognozy -> okap.db "Odczytuje historię wizyt" "SQL"
        okap.prognozy -> okap.redis "Publikuje prognozy" "RESP"
    }

    views {
        properties {
            "plantuml.title" "false"
            "c4plantuml.legend" "false"
            "c4plantuml.tags" "true"
        }

        container okap "Kontenery" "Diagram kontenerów (C4, poziom 2) systemu OKAP." {
            include *
            autoLayout tb
        }

        styles {
            # standardowa paleta C4
            element "Person" {
                shape Person
                background #08427b
                color #ffffff
            }
            element "Software System" {
                background #1168bd
                color #ffffff
            }
            element "Container" {
                background #438dd5
                color #ffffff
            }
            element "Przeglądarka" {
                shape WebBrowser
            }
            element "Baza danych" {
                shape Cylinder
            }
            element "Zewnętrzny" {
                background #999999
                color #ffffff
            }
            relationship "Relationship" {
                style solid
            }
        }
    }
}
