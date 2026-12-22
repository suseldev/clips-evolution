(deftemplate odpowiedz
    (slot cecha (type SYMBOL))
    (slot wartosc (type SYMBOL)))

(deftemplate pytanie
    (slot cecha (type SYMBOL))
    (multislot opcje (type SYMBOL)))

(deftemplate wynik
    (slot gatunek (type STRING))
    (slot gen (type STRING))
    (slot uwaga (type STRING) (default "")))

(deffunction zapytaj (?cecha $?opcje)
    (assert (pytanie (cecha ?cecha) (opcje $?opcje))))

(defrule usun-pytanie-po-odpowiedzi
    ?p <- (pytanie (cecha ?cecha))
    (odpowiedz (cecha ?cecha))
    =>
    (retract ?p))

(defrule ulubione-zajecie
    (not (odpowiedz (cecha zajecie)))
    =>
    (zapytaj zajecie bieganie jedzenie plywanie spanie pary nie-rozumiem))

(defrule owca
    (odpowiedz (cecha zajecie) (wartosc nie-rozumiem))
    =>
    (assert (wynik
        (gatunek "Belgijska owca mleczna")
        (gen "Pechowiec")
        (uwaga "Spokojnie, nikt nie oczekuje, że zrozumiesz ten schemat."))))


(defrule tempo-biegu
    (odpowiedz (cecha zajecie) (wartosc bieganie))
    (not (odpowiedz (cecha tempo-biegu)))
    =>
    (zapytaj tempo-biegu szybko lot spacer))

(defrule miejsce-biegania
    (odpowiedz (cecha zajecie) (wartosc bieganie))
    (odpowiedz (cecha tempo-biegu) (wartosc szybko))
    (not (odpowiedz (cecha w-budynku)))
    =>
    (zapytaj w-budynku tak nie))

(defrule mieszkanie
    (odpowiedz (cecha tempo-biegu) (wartosc szybko))
    (odpowiedz (cecha w-budynku) (wartosc tak))
    (not (odpowiedz (cecha mieszkanie)))
    =>
    (zapytaj mieszkanie oznaczam-teren miedzy-pietrami))

(defrule sznaucer
    (odpowiedz (cecha w-budynku) (wartosc tak))
    (odpowiedz (cecha mieszkanie) (wartosc oznaczam-teren))
    =>
    (assert (wynik
        (gatunek "Sznaucer miniaturowy")
        (gen "Bogacz"))))

(defrule karaluch
    (odpowiedz (cecha w-budynku) (wartosc tak))
    (odpowiedz (cecha mieszkanie) (wartosc miedzy-pietrami))
    =>
    (assert (wynik
        (gatunek "Karaluch")
        (gen "Nałogowiec"))))

(defrule muzyka-do-biegania
    (odpowiedz (cecha tempo-biegu) (wartosc szybko))
    (odpowiedz (cecha w-budynku) (wartosc nie))
    (not (odpowiedz (cecha piosenka)))
    =>
    (zapytaj piosenka kentucky hakuna-matata))

(defrule kon
    (odpowiedz (cecha w-budynku) (wartosc nie))
    (odpowiedz (cecha piosenka) (wartosc kentucky))
    =>
    (assert (wynik
        (gatunek "Amerykański koń ćwierćmilowy")
        (gen "Dusza towarzystwa"))))

(defrule lew
    (odpowiedz (cecha w-budynku) (wartosc nie))
    (odpowiedz (cecha piosenka) (wartosc hakuna-matata))
    =>
    (assert (wynik
        (gatunek "Lew afrykański")
        (gen "Gwiazda"))))

(defrule latanie
    (odpowiedz (cecha zajecie) (wartosc bieganie))
    (odpowiedz (cecha tempo-biegu) (wartosc lot))
    (not (odpowiedz (cecha lata-doslownie)))
    =>
    (zapytaj lata-doslownie tak nie))

(defrule sokol
    (odpowiedz (cecha tempo-biegu) (wartosc lot))
    (odpowiedz (cecha lata-doslownie) (wartosc tak))
    =>
    (assert (wynik
        (gatunek "Sokół wędrowny")
        (gen "Buntownik"))))

(defrule znaczenie-lotu
    (odpowiedz (cecha tempo-biegu) (wartosc lot))
    (odpowiedz (cecha lata-doslownie) (wartosc nie))
    (not (odpowiedz (cecha rodzaj-lotu)))
    =>
    (zapytaj rodzaj-lotu we-snie w-przenosni))

(defrule strus
    (odpowiedz (cecha lata-doslownie) (wartosc nie))
    (odpowiedz (cecha rodzaj-lotu) (wartosc we-snie))
    =>
    (assert (wynik
        (gatunek "Struś z Tanzanii")
        (gen "Flirciarz"))))

(defrule gepard
    (odpowiedz (cecha lata-doslownie) (wartosc nie))
    (odpowiedz (cecha rodzaj-lotu) (wartosc w-przenosni))
    =>
    (assert (wynik
        (gatunek "Gepard")
        (gen "Sportowiec"))))

(defrule tempo-chodu
    (odpowiedz (cecha zajecie) (wartosc bieganie))
    (odpowiedz (cecha tempo-biegu) (wartosc spacer))
    (not (odpowiedz (cecha szybki-krok)))
    =>
    (zapytaj szybki-krok tak nie))

(defrule zolw
    (odpowiedz (cecha tempo-biegu) (wartosc spacer))
    (odpowiedz (cecha szybki-krok) (wartosc nie))
    =>
    (assert (wynik
        (gatunek "Żółw słoniowy z Galapagos")
        (gen "Mózgowiec"))))

(defrule postawa
    (odpowiedz (cecha tempo-biegu) (wartosc spacer))
    (odpowiedz (cecha szybki-krok) (wartosc tak))
    (not (odpowiedz (cecha sylwetka)))
    =>
    (zapytaj sylwetka prosta quasimodo))

(defrule kangur
    (odpowiedz (cecha szybki-krok) (wartosc tak))
    (odpowiedz (cecha sylwetka) (wartosc prosta))
    =>
    (assert (wynik
        (gatunek "Kangur antylopi")
        (gen "Dusza towarzystwa"))))

(defrule goryl
    (odpowiedz (cecha szybki-krok) (wartosc tak))
    (odpowiedz (cecha sylwetka) (wartosc quasimodo))
    =>
    (assert (wynik
        (gatunek "Goryl srebrnogrzbiety")
        (gen "Sportowiec"))))


(defrule rodzaj-jedzenia
    (odpowiedz (cecha zajecie) (wartosc jedzenie))
    (not (odpowiedz (cecha dieta)))
    =>
    (zapytaj dieta bez-miesa wszystko z-krwia))

(defrule styl-zycia
    (odpowiedz (cecha zajecie) (wartosc jedzenie))
    (odpowiedz (cecha dieta) (wartosc bez-miesa))
    (not (odpowiedz (cecha hipis)))
    =>
    (zapytaj hipis tak nie))

(defrule zarost
    (odpowiedz (cecha dieta) (wartosc bez-miesa))
    (odpowiedz (cecha hipis) (wartosc tak))
    (not (odpowiedz (cecha zarost)))
    =>
    (zapytaj zarost cale-cialo tatuaze))

(defrule jak
    (odpowiedz (cecha hipis) (wartosc tak))
    (odpowiedz (cecha zarost) (wartosc cale-cialo))
    =>
    (assert (wynik
        (gatunek "Jak włochaty")
        (gen "Nałogowiec"))))

(defrule zebra
    (odpowiedz (cecha hipis) (wartosc tak))
    (odpowiedz (cecha zarost) (wartosc tatuaze))
    =>
    (assert (wynik
        (gatunek "Zebra Granta")
        (gen "Buntownik"))))

(defrule glosowanie
    (odpowiedz (cecha dieta) (wartosc bez-miesa))
    (odpowiedz (cecha hipis) (wartosc nie))
    (not (odpowiedz (cecha glos)))
    =>
    (zapytaj glos podziemie bron))

(defrule dzdzownica
    (odpowiedz (cecha hipis) (wartosc nie))
    (odpowiedz (cecha glos) (wartosc podziemie))
    =>
    (assert (wynik
        (gatunek "Dżdżownica ogrodowa")
        (gen "Mózgowiec"))))

(defrule slon
    (odpowiedz (cecha hipis) (wartosc nie))
    (odpowiedz (cecha glos) (wartosc bron))
    =>
    (assert (wynik
        (gatunek "Słoń afrykański")
        (gen "Bogacz"))))

(defrule wspinaczka
    (odpowiedz (cecha zajecie) (wartosc jedzenie))
    (odpowiedz (cecha dieta) (wartosc wszystko))
    (not (odpowiedz (cecha wejdzie-na-drzewo)))
    =>
    (zapytaj wejdzie-na-drzewo tak nie))

(defrule predkosc-wspinaczki
    (odpowiedz (cecha dieta) (wartosc wszystko))
    (odpowiedz (cecha wejdzie-na-drzewo) (wartosc tak))
    (not (odpowiedz (cecha tempo-wspinaczki)))
    =>
    (zapytaj tempo-wspinaczki szybciej wolniej))

(defrule niedzwiedz
    (odpowiedz (cecha wejdzie-na-drzewo) (wartosc tak))
    (odpowiedz (cecha tempo-wspinaczki) (wartosc szybciej))
    =>
    (assert (wynik
        (gatunek "Niedźwiedź himalajski")
        (gen "Sportowiec"))))

(defrule leniwiec
    (odpowiedz (cecha wejdzie-na-drzewo) (wartosc tak))
    (odpowiedz (cecha tempo-wspinaczki) (wartosc wolniej))
    =>
    (assert (wynik
        (gatunek "Leniwiec dwupalczasty")
        (gen "Pechowiec"))))

(defrule powod-lenistwa
    (odpowiedz (cecha dieta) (wartosc wszystko))
    (odpowiedz (cecha wejdzie-na-drzewo) (wartosc nie))
    (not (odpowiedz (cecha powod-lenistwa)))
    =>
    (zapytaj powod-lenistwa dlugi-sen smietniki))

(defrule swistak
    (odpowiedz (cecha wejdzie-na-drzewo) (wartosc nie))
    (odpowiedz (cecha powod-lenistwa) (wartosc dlugi-sen))
    =>
    (assert (wynik
        (gatunek "Świstak alpejski")
        (gen "Gwiazda"))))

(defrule szop
    (odpowiedz (cecha wejdzie-na-drzewo) (wartosc nie))
    (odpowiedz (cecha powod-lenistwa) (wartosc smietniki))
    =>
    (assert (wynik
        (gatunek "Szop pracz")
        (gen "Nałogowiec"))))

(defrule polowanie
    (odpowiedz (cecha zajecie) (wartosc jedzenie))
    (odpowiedz (cecha dieta) (wartosc z-krwia))
    (not (odpowiedz (cecha zabija-zdobycz)))
    =>
    (zapytaj zabija-zdobycz tak nie))

(defrule czas-polowania
    (odpowiedz (cecha dieta) (wartosc z-krwia))
    (odpowiedz (cecha zabija-zdobycz) (wartosc tak))
    (not (odpowiedz (cecha czas-polowania)))
    =>
    (zapytaj czas-polowania sekundy godziny na-pozniej))

(defrule krokodyl
    (odpowiedz (cecha zabija-zdobycz) (wartosc tak))
    (odpowiedz (cecha czas-polowania) (wartosc sekundy))
    =>
    (assert (wynik
        (gatunek "Krokodyl różańcowy")
        (gen "Sportowiec"))))

(defrule pyton
    (odpowiedz (cecha zabija-zdobycz) (wartosc tak))
    (odpowiedz (cecha czas-polowania) (wartosc godziny))
    =>
    (assert (wynik
        (gatunek "Pyton birmański")
        (gen "Wybuchowy charakter"))))

(defrule czarna-wdowa
    (odpowiedz (cecha zabija-zdobycz) (wartosc tak))
    (odpowiedz (cecha czas-polowania) (wartosc na-pozniej))
    =>
    (assert (wynik
        (gatunek "Czarna wdowa")
        (gen "Gwiazda"))))

(defrule powod-braku-polowania
    (odpowiedz (cecha dieta) (wartosc z-krwia))
    (odpowiedz (cecha zabija-zdobycz) (wartosc nie))
    (not (odpowiedz (cecha powod-braku-polowania)))
    =>
    (zapytaj powod-braku-polowania ktos-inny krwisty-stek))

(defrule sep
    (odpowiedz (cecha zabija-zdobycz) (wartosc nie))
    (odpowiedz (cecha powod-braku-polowania) (wartosc ktos-inny))
    =>
    (assert (wynik
        (gatunek "Sęp plamisty")
        (gen "Buntownik"))))

(defrule pijawka
    (odpowiedz (cecha zabija-zdobycz) (wartosc nie))
    (odpowiedz (cecha powod-braku-polowania) (wartosc krwisty-stek))
    =>
    (assert (wynik
        (gatunek "Pijawka końska")
        (gen "Nałogowiec"))))


(defrule miejsce-plywania
    (odpowiedz (cecha zajecie) (wartosc plywanie))
    (not (odpowiedz (cecha miejsce-plywania)))
    =>
    (zapytaj miejsce-plywania piasek plycizny morze glebiny))

(defrule waran
    (odpowiedz (cecha zajecie) (wartosc plywanie))
    (odpowiedz (cecha miejsce-plywania) (wartosc piasek))
    =>
    (assert (wynik
        (gatunek "Waran pustynny")
        (gen "Buntownik"))))

(defrule rodzaj-plycizny
    (odpowiedz (cecha zajecie) (wartosc plywanie))
    (odpowiedz (cecha miejsce-plywania) (wartosc plycizny))
    (not (odpowiedz (cecha plycizna)))
    =>
    (zapytaj plycizna kaluze stawy-i-jeziora rzeki-i-strumienie))

(defrule jedzenie-frytek
    (odpowiedz (cecha miejsce-plywania) (wartosc plycizny))
    (odpowiedz (cecha plycizna) (wartosc kaluze))
    (not (odpowiedz (cecha frytki)))
    =>
    (zapytaj frytki tak-i-precle nie))

(defrule golab
    (odpowiedz (cecha plycizna) (wartosc kaluze))
    (odpowiedz (cecha frytki) (wartosc tak-i-precle))
    =>
    (assert (wynik
        (gatunek "Gołąb miejski")
        (gen "Pechowiec"))))

(defrule glony
    (odpowiedz (cecha plycizna) (wartosc kaluze))
    (odpowiedz (cecha frytki) (wartosc nie))
    =>
    (assert (wynik
        (gatunek "Prawdopodobnie glony")
        (gen "Mózgowiec"))))

(defrule plywalnosc
    (odpowiedz (cecha miejsce-plywania) (wartosc plycizny))
    (odpowiedz (cecha plycizna) (wartosc stawy-i-jeziora))
    (not (odpowiedz (cecha plywalnosc)))
    =>
    (zapytaj plywalnosc tone unosze-sie))

(defrule skojka
    (odpowiedz (cecha plycizna) (wartosc stawy-i-jeziora))
    (odpowiedz (cecha plywalnosc) (wartosc tone))
    =>
    (assert (wynik
        (gatunek "Skójka gruboskorupowa")
        (gen "Mózgowiec"))))

(defrule ges
    (odpowiedz (cecha plycizna) (wartosc stawy-i-jeziora))
    (odpowiedz (cecha plywalnosc) (wartosc unosze-sie))
    =>
    (assert (wynik
        (gatunek "Śnieżyca")
        (gen "Flirciarz"))))

(defrule styl-plywania
    (odpowiedz (cecha miejsce-plywania) (wartosc plycizny))
    (odpowiedz (cecha plycizna) (wartosc rzeki-i-strumienie))
    (not (odpowiedz (cecha styl-plywania)))
    =>
    (zapytaj styl-plywania zabawa intensywnie))

(defrule wydra
    (odpowiedz (cecha plycizna) (wartosc rzeki-i-strumienie))
    (odpowiedz (cecha styl-plywania) (wartosc zabawa))
    =>
    (assert (wynik
        (gatunek "Wydra europejska")
        (gen "Dusza towarzystwa"))))

(defrule pirania
    (odpowiedz (cecha plycizna) (wartosc rzeki-i-strumienie))
    (odpowiedz (cecha styl-plywania) (wartosc intensywnie))
    =>
    (assert (wynik
        (gatunek "Pirania czerwona")
        (gen "Wybuchowy charakter"))))

(defrule samotne-plywanie
    (odpowiedz (cecha zajecie) (wartosc plywanie))
    (odpowiedz (cecha miejsce-plywania) (wartosc morze))
    (not (odpowiedz (cecha samotnie)))
    =>
    (zapytaj samotnie tak nie))

(defrule powod-samotnosci
    (odpowiedz (cecha miejsce-plywania) (wartosc morze))
    (odpowiedz (cecha samotnie) (wartosc tak))
    (not (odpowiedz (cecha powod-samotnosci)))
    =>
    (zapytaj powod-samotnosci zlosliwosc niewidzialnosc))

(defrule rekin
    (odpowiedz (cecha samotnie) (wartosc tak))
    (odpowiedz (cecha powod-samotnosci) (wartosc zlosliwosc))
    =>
    (assert (wynik
        (gatunek "Żarłacz tępogłowy")
        (gen "Wybuchowy charakter"))))

(defrule meduza
    (odpowiedz (cecha samotnie) (wartosc tak))
    (odpowiedz (cecha powod-samotnosci) (wartosc niewidzialnosc))
    =>
    (assert (wynik
        (gatunek "Przezroczysta meduza")
        (gen "Buntownik"))))

(defrule towarzystwo
    (odpowiedz (cecha miejsce-plywania) (wartosc morze))
    (odpowiedz (cecha samotnie) (wartosc nie))
    (not (odpowiedz (cecha towarzystwo)))
    =>
    (zapytaj towarzystwo druga-polowka znajomi))

(defrule ustniczek
    (odpowiedz (cecha samotnie) (wartosc nie))
    (odpowiedz (cecha towarzystwo) (wartosc druga-polowka))
    =>
    (assert (wynik
        (gatunek "Ustniczek czarny")
        (gen "Flirciarz"))))

(defrule barakuda
    (odpowiedz (cecha samotnie) (wartosc nie))
    (odpowiedz (cecha towarzystwo) (wartosc znajomi))
    =>
    (assert (wynik
        (gatunek "Barakuda żółtoogoniasta")
        (gen "Dusza towarzystwa"))))

(defrule wyglad-w-glebinach
    (odpowiedz (cecha zajecie) (wartosc plywanie))
    (odpowiedz (cecha miejsce-plywania) (wartosc glebiny))
    (not (odpowiedz (cecha straszny-wyglad)))
    =>
    (zapytaj straszny-wyglad tak nie))

(defrule budowa-ciala
    (odpowiedz (cecha miejsce-plywania) (wartosc glebiny))
    (odpowiedz (cecha straszny-wyglad) (wartosc tak|nie))
    (not (odpowiedz (cecha przewaga)))
    =>
    (zapytaj przewaga zeby odnoza))

(defrule zmijowiec
    (odpowiedz (cecha miejsce-plywania) (wartosc glebiny))
    (odpowiedz (cecha przewaga) (wartosc zeby))
    =>
    (assert (wynik
        (gatunek "Żmijowiec")
        (gen "Wybuchowy charakter"))))

(defrule kalamarnica
    (odpowiedz (cecha miejsce-plywania) (wartosc glebiny))
    (odpowiedz (cecha przewaga) (wartosc odnoza))
    =>
    (assert (wynik
        (gatunek "Kałamarnica olbrzymia")
        (gen "Mózgowiec"))))


(defrule praca-w-nocy
    (odpowiedz (cecha zajecie) (wartosc spanie))
    (not (odpowiedz (cecha nocna-zmiana)))
    =>
    (zapytaj nocna-zmiana tak nie))

(defrule nietoperz
    (odpowiedz (cecha zajecie) (wartosc spanie))
    (odpowiedz (cecha nocna-zmiana) (wartosc tak))
    =>
    (assert (wynik
        (gatunek "Brązowy nietoperz")
        (gen "Nałogowiec"))))

(defrule przytulanie
    (odpowiedz (cecha zajecie) (wartosc spanie))
    (odpowiedz (cecha nocna-zmiana) (wartosc nie))
    (not (odpowiedz (cecha przytulny)))
    =>
    (zapytaj przytulny tylko-mama inni))

(defrule pancernik
    (odpowiedz (cecha nocna-zmiana) (wartosc nie))
    (odpowiedz (cecha przytulny) (wartosc tylko-mama))
    =>
    (assert (wynik
        (gatunek "Pancernik olbrzymi")
        (gen "Bogacz"))))

(defrule koala
    (odpowiedz (cecha nocna-zmiana) (wartosc nie))
    (odpowiedz (cecha przytulny) (wartosc inni))
    =>
    (assert (wynik
        (gatunek "Koala")
        (gen "Flirciarz"))))


(defrule trwalosc-zwiazku
    (odpowiedz (cecha zajecie) (wartosc pary))
    (not (odpowiedz (cecha krotka-znajomosc)))
    =>
    (zapytaj krotka-znajomosc tak nie))

(defrule delfin
    (odpowiedz (cecha zajecie) (wartosc pary))
    (odpowiedz (cecha krotka-znajomosc) (wartosc tak))
    =>
    (assert (wynik
        (gatunek "Delfin butlonosy")
        (gen "Flirciarz"))))

(defrule opieka-nad-potomstwem
    (odpowiedz (cecha zajecie) (wartosc pary))
    (odpowiedz (cecha krotka-znajomosc) (wartosc nie))
    (not (odpowiedz (cecha tata-w-domu)))
    =>
    (zapytaj tata-w-domu tak nie))

(defrule konik-morski
    (odpowiedz (cecha krotka-znajomosc) (wartosc nie))
    (odpowiedz (cecha tata-w-domu) (wartosc tak))
    =>
    (assert (wynik
        (gatunek "Karłowaty konik morski")
        (gen "Bogacz"))))

(defrule turkawka
    (odpowiedz (cecha krotka-znajomosc) (wartosc nie))
    (odpowiedz (cecha tata-w-domu) (wartosc nie))
    =>
    (assert (wynik
        (gatunek "Turkawka")
        (gen "Gwiazda"))))
