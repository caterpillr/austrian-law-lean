import AustrianLawLean.BKUVG.Beitraege
import AustrianLawLean.BKUVG.Dienstunfall
import AustrianLawLean.BKUVG.Leistungen
import AustrianLawLean.BKUVG.Versehrtenrente
import AustrianLawLean.BKUVG.Hinterbliebenenrente
import AustrianLawLean.NVG.Beitrag
import AustrianLawLean.NVG.Pension
import AustrianLawLean.NVG.Hinterbliebene

/-!
# Fall: Ein Sturz im Homeoffice und eine Notarin vor der Pension

**Fiktiver Fall.** Alle Personen, Orte und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall und kein Aktenzeichen. Die Beträge des NVG sind die Werte des Gesetzestextes von 2020; die
Anpassungsfaktoren (§ 23 NVG) stehen nicht im RIS und fehlen deshalb. Der Beitragssatz der Notarversorgung (14 %), die Bemessungsgrundlage der Unfallversicherung (3 000 Euro) und der Grad der Minderung der
Erwerbsfähigkeit sind Annahmen des Falles.

## Sachverhalt

Anton ist Bundesbeamter und nach dem B-KUVG versichert; seine Beitragsgrundlage beträgt im Jahr 2026 4 000 Euro im Monat. Am 3. Februar 2027 stürzt er im Homeoffice auf der Treppe, als er mit dem Mobiltelefon für den Dienst telefoniert; er ist dabei
ausschließlich dienstlich tätig. Er fragt sich:

1. Wie viel Beitrag zahlt er für die Krankenversicherung im Monat selbst, wie viel sein Dienstgeber?
2. Ist der Sturz ein Dienstunfall? Wie wäre es, wenn er beim privaten Mittagessen in der Wohnung gestürzt wäre?
3. Nach drei Monaten ist er noch um 60 v. H. in der Erwerbsfähigkeit gemindert, die Bemessungsgrundlage beträgt 3 000 Euro, er hat zwei Kinder unter 18. Was bekommt er im Monat? Kann er seine Rente abfinden lassen?
4. Er bezahlt am 10. Jänner 2027 eine Wahlarztrechnung. Bis wann kann er Kostenerstattung beantragen?
5. Hätte der Sturz zum Tod geführt: Was bekämen seine 62-jährige Frau Anna und seine zwei Kinder als Hinterbliebenenrente, und wer bekäme einen Teilersatz der Bestattungskosten (8 000 Euro, von Anna getragen)?

Cornelius ist Notar. Seine Beitragsgrundlage in der Notarversorgung beträgt in einem Monat nur 1 000 Euro (Urlaub, Substitutionen).

6. Wie hoch ist sein Beitrag, wenn der Beitragssatz 14 % beträgt?
7. Er hat 280 anrechenbare Versorgungsmonate und eine durchschnittliche Beitragsgrundlage von 5 000 Euro, sein Amt erlischt am 15. September 2027, er wird am selben Tag 67 Jahre alt (804 Monate). Wie hoch ist seine vorzeitige Alterspension nach den beiden Fassungen des § 57 NVG?
8. Seine Kollegin Doris erreicht ihren Versorgungsfall am 1. September 2027. Welches Regelpensionsalter gilt?

## Was der Fall zeigt

* **Beitrag (Teil 1):** Der allgemeine Beitrag beträgt 7,635 % von 4 000 Euro, das sind 305,40 Euro; Anton trägt 164,00 Euro (4,1 %), der Dienstgeber 141,40 Euro (3,535 %); die Beitragsgrundlage liegt unter der Höchstbeitragsgrundlage von 6 930 Euro
  (`beitrag_anton`).
* **Dienstunfall (Teil 2):** Ein Unfall in den eigenen Wohnräumen ist ein Dienstunfall, wenn die objektivierte Handlungstendenz ausschließlich dienstlich war (OGH RS0133633, im Modell `wohnung_handlungstendenz`); beim privaten Mittagessen ist es keiner (`sturz_im_homeoffice`).
* **Rente (Teil 3):** 60 v. H. gelten als Schwerversehrtheit (ab 50 v. H.): Teilrente 1 200 Euro (60 v. H. der Vollrente von 2 000 Euro), Zusatzrente 240 Euro (20 % für unter 70 v. H.) und Kinderzuschuss je Kind 76,31 Euro (Lesart: Obergrenze je Kind; die 10 % von 1 440 Euro wären 144 Euro, 10 % von 1 440 Euro wären 144 Euro),
  zusammen 15 262 Cent für zwei Kinder (`rente_anton`). Die Rente liegt über 25 v. H. der Vollrente: Eine Abfindung ist nur auf Antrag und bei gewährleisteter wirtschaftlicher Sicherung möglich, die Zustimmung allein genügt nicht (`abfindung_anton`).
* **Frist (Teil 4):** Die 42 Monate nach der Inanspruchnahme enden nach der Lesart der Monatsrechnung mit dem 10. Juli 2030; am 11. Juli 2030 (Donnerstag) ist der Anspruch verfallen (`kostenerstattung_frist`).
* **Hinterbliebene (Teil 5):** Die Witwenrente beträgt mit 62 Jahren 40 v. H. der Bemessungsgrundlage (1 200 Euro), die Waisenrente je Kind 20 v. H. (600 Euro); zusammen 2 400 Euro, genau das Höchstausmaß von 80 v. H. (2 400 Euro), daher keine Kürzung. Ein Witwer hätte mit 62 Jahren noch keine
  erhöhte Rente (`hinterbliebene_anna`). Der Teilersatz der Bestattungskosten beträgt 3 000 Euro und geht an Anna, einen Überschuss gibt es nicht (`bestattung_anna`).
* **Notarbeitrag (Teil 6):** Der Mindestbeitrag von 297,43 Euro erhöht sich bei 14 % für vier volle Prozentpunkte über 10 % um 4 mal 29,73 Euro auf 416,35 Euro; die 14 % von 1 000 Euro wären nur 140 Euro (`notarbeitrag`).
* **Alterspension (Teil 7):** Der Stichtag ist der 1. Oktober 2027 (der erste Tag des Monats nach dem Erlöschen des Amts, § 43 Abs 2 Satz 2 NVG; Lesart, `stichtag_cornelius`). Die bemessene Pension (Grundbetrag, 280 Steigerungsmonate, Zusatzpension von 16 % des Durchschnitts) beträgt 2 699,54 Euro, nach dem Abschlag von 14,40 % 2 310,81 Euro. Nach der Fassung bis 2026 gebührt der Mindestbetrag von 2 955,17 Euro, nach der
  Fassung ab 2027 wegen weniger als 300 Versorgungsmonaten nur 80 % davon, 2 364,13 Euro (`alterspension_cornelius`). Für seinen Stichtag nach dem 1. Jänner 2027 gilt die Fassung ab 2027; offen bleibt nur die Geltung für Stichtage vor 2027 (§ 115 NVG nennt nur das Inkrafttreten).
* **Lücke (Teil 8):** Das Wort „nach dem 1. September 2027“ und das Wort „vor dem 1. September 2027“ lassen den 1. September 2027 selbst aus: Für Doris gibt es nach dem Wortlaut kein Regelpensionsalter (`regelalter_doris`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut und die NOR-Nummern stehen in den Dateiköpfen der importierten Module: `BKUVG.Beitraege`, `BKUVG.Dienstunfall`, `BKUVG.Leistungen`, `BKUVG.Versehrtenrente`, `BKUVG.Hinterbliebenenrente`, `NVG.Beitrag`, `NVG.Pension`.
Alle Daten liegen nach dem Fassungsstichtag. Eine künftige Fassung ist nur für § 57 NVG kundgemacht (ab 1. Jänner 2027); beide Fassungen sind gegenübergestellt und nicht vermischt. Für die B-KUVG-Paragraphen und die übrigen NVG-Paragraphen ist keine künftige Fassung kundgemacht.

## Nicht modelliert

* Ob die Minderung der Erwerbsfähigkeit 60 v. H. beträgt und wie die Bemessungsgrundlage (§ 93 B-KUVG) zu berechnen ist (Sachverständigenfrage, Annahme des Falles), der Betrag der Abfindung und das Ermessen der Anstalt.
* Der Beitragssatz der Notarversorgung (Hauptversammlung), die Anpassungsfaktoren (§ 23 NVG) und das Wiederaufleben und die Abfertigung der Witwenrente (hier nicht einschlägig).
* Die Kinder des Notars, Witwen- und Waisenpension der Notarversorgung (siehe `NVG.Hinterbliebene`); ein Praxisfall aus der Rechtsprechung fehlt, weil es zu den Paragraphen der Notarversorgung keine veröffentlichte Entscheidung gibt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Beamtenversicherung

open BKUVG.Beitraege in
/-- Teil 1: Der Beitrag von Anton und seinem Dienstgeber. -/
theorem beitrag_anton :
    beitrag .allgemein (beitragsgrundlage ASVG.Beitragsgrundlage.hbgTag2026 beitragszeitraumTage 400000) = 30540 ∧
    anteile .allgemein false 400000 = { versicherter := 16400, dienstgeber := 14140 } := by
  decide

open BKUVG.Dienstunfall in
/-- Teil 2: Der Sturz im Homeoffice bei ausschließlich dienstlicher Tätigkeit ist ein Dienstunfall; beim privaten Mittagessen nicht. -/
theorem sturz_im_homeoffice :
    beurteilung { musterUnfall with inWohnung := true, handlungstendenzDienstlich := true } = .dienstunfall .wohnungDienstlich ∧
    beurteilung { musterUnfall with inWohnung := true, handlungstendenzDienstlich := false } = .keinDienstunfall := by
  decide

open BKUVG.Versehrtenrente in
/-- Teil 3: Die Leistung bei 60 v. H. und zwei Kindern; der Anspruch besteht über drei Monate hinaus. -/
theorem rente_anton :
    entscheidung 300000 60 2 true false = .rente { versehrtenrente := 120000, zusatzrente := 24000, kinderzuschuesse := 15262 } ∧
    (berechne 300000 60 2).summe = 159262 := by
  decide

open BKUVG.Versehrtenrente in
/-- Teil 3 (Abfindung): Bei mehr als 25 v. H. nur auf Antrag und bei gewährleisteter Sicherung; die Zustimmung allein genügt nicht. -/
theorem abfindung_anton :
    abfindung 60 true false false = .ausgeschlossen ∧ abfindung 60 false true true = .aufAntragAbs2 := by
  decide

open BKUVG.Leistungen in
/-- Teil 4: Die Frist für die Kostenerstattung endet nach 42 Monaten (Lesart der Monatsrechnung). -/
theorem kostenerstattung_frist :
    rechtzeitig .kostenerstattung ⟨2027, 1, 10⟩ none ⟨2030, 7, 10⟩ = .ja ∧ rechtzeitig .kostenerstattung ⟨2027, 1, 10⟩ none ⟨2030, 7, 11⟩ = .nein := by
  decide +kernel

open BKUVG.Hinterbliebenenrente in
/-- Teil 5: Hinterbliebenenrenten, wenn der Sturz zum Tod geführt hätte: Anna (62) 40 v. H., zwei Kinder je 20 v. H., zusammen genau im Höchstausmaß von 80 v. H.; ein 62-jähriger Witwer erhielte 20 v. H. -/
theorem hinterbliebene_anna :
    witwenrente 300000 .witwe 62 false false = 120000 ∧ witwenrente 300000 .witwer 62 false false = 60000 ∧
    waisenrente 300000 false = 60000 ∧ hoechstausmass 300000 none = 240000 ∧
    witwenrente 300000 .witwe 62 false false + 2 * waisenrente 300000 false = hoechstausmass 300000 none ∧
    gekuerzt 240000 240000 120000 = 120000 := by
  decide

open BKUVG.Hinterbliebenenrente in
/-- Teil 5 (Bestattung): Der Teilersatz in Höhe der Bemessungsgrundlage geht an Anna, die 8 000 Euro Kosten getragen hat; kein Überschuss. -/
theorem bestattung_anna :
    anTraegerDerKosten 300000 800000 = 300000 ∧ ueberschuss 300000 800000 = 0 := by
  decide

open NVG.Beitrag in
/-- Teil 6: Der Beitrag des Notars bei 14 % und 1 000 Euro Beitragsgrundlage ist der Mindestbeitrag von 416,35 Euro. -/
theorem notarbeitrag :
    beitrag 1400 100000 [] = 41635 ∧ rundeKaufm (1400 * 100000) 10000 = 14000 ∧ mindestbeitrag 1400 [] = 41635 := by
  decide

open NVG.Pension in
/-- Teil 7: Der Stichtag des Cornelius ist der 1. Oktober 2027. -/
theorem stichtag_cornelius :
    stichtag ⟨2027, 9, 15⟩ = ⟨2027, 10, 1⟩ ∧ regelalter ⟨2027, 10, 1⟩ = .siebzig := by
  decide

open NVG.Pension in
/-- Teil 7: Die vorzeitige Alterspension des Cornelius in beiden Fassungen. -/
theorem alterspension_cornelius :
    bemessen (betraege []) 280 0 500000 = 269954 ∧ kuerzungBp .vorzeitigeAlter 804 = 1440 ∧
    nachAbschlag 269954 1440 = 231081 ∧
    alterspension .bis2026 .vorzeitigeAlter (betraege []) 280 0 500000 804 ⟨2027, 10, 1⟩ = .betrag 295517 ∧
    alterspension .ab2027 .vorzeitigeAlter (betraege []) 280 0 500000 804 ⟨2027, 10, 1⟩ = .betrag 236413 ∧
    anspruch 804 true ⟨2027, 10, 1⟩ = .vorzeitigeAlterspension := by
  decide +kernel

open NVG.Pension in
/-- Teil 8: Für Doris, deren Stichtag der 1. September 2027 ist, gibt es nach dem Wortlaut kein Regelpensionsalter. -/
theorem regelalter_doris :
    stichtag ⟨2027, 9, 1⟩ = ⟨2027, 9, 1⟩ ∧ regelalter ⟨2027, 9, 1⟩ = .luecke ∧
    alterspension .ab2027 .alter (betraege []) 280 0 500000 840 ⟨2027, 9, 1⟩ = .nichtModelliert .stichtagLuecke := by
  decide +kernel

end AustrianLawLean.Faelle.Beamtenversicherung
