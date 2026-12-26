import AustrianLawLean.ABGB.Schenkungsanrechnung

/-!
# Praxisfall 8: Enkel hat ein Grundstück geschenkt bekommen, die Tochter der Erblasserin verlangt ihren Pflichtteilsfehlbetrag von ihm

Der OGH billigt die Rechenmethode der Vorinstanzen (Schenkungen an Enkel und Mutter der Verlassenschaft zuschlagen, Pflichtteil von der erhöhten
Verlassenschaft, anteilige Haftung des Enkels für den Fehlbetrag); die Zahlen (Pflichtteil, Fehlbetrag, 52,96 %) nennt das Erstgericht (Rz 4), der OGH
rechnet sie nicht selbst nach. Das Modell kommt auf denselben Pflichtteil, denselben Fehlbetrag und denselben Anteil.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** OGH 2 Ob 166/20f, 28. 1. 2021 (Beschluss, die außerordentliche Revision des Beklagten wurde zurückgewiesen; das
  Urteil der Vorinstanzen blieb damit bestehen)
* **ECLI:** ECLI:AT:OGH0002:2021:0020OB00166.20F.0128.000
* **RIS-Dokumentnummer:** JJT_20210128_OGH0002_0020OB00166_20F0000_000
* **Angewandter Rechtssatz:** RS0133335 (`JJR_20200806_OGH0002_0020OB00195_19V0000_001`; 2 Ob 195/19v bis 2 Ob 79/24t, fünf Entscheidungen): „Eine
  Schenkung ist nach § 783 Abs 1 Satz 1 ABGB nur dann unbefristet hinzuzurechnen, wenn der Beschenkte sowohl im Zeitpunkt der Schenkung als auch im
  Zeitpunkt des Todes des Erblassers zum Kreis der Pflichtteilsberechtigten gehörte.“
* **Tragende Stelle (RIS-Volltext, Rz 10 und 12):** „Der Oberste Gerichtshof hat mittlerweile in der ausführlich begründeten Entscheidung 2 Ob 195/19v =
  RS0133335 ausgesprochen, dass eine Schenkung nach § 783 Abs 1 Satz 1 ABGB nF dann unbefristet hinzuzurechnen ist, wenn der Beschenkte sowohl im
  Zeitpunkt der Schenkung als auch im Zeitpunkt des Todes des Erblassers zum Kreis der Pflichtteilsberechtigten (§ 757 ABGB) gehörte.“ Und: „Danach ist
  eine Schenkung der Verlassenschaft rechnerisch hinzuzuschlagen. Von der dadurch vergrößerten Verlassenschaft sind die Pflichtteile zu ermitteln. Auch zur
  Ermittlung des Fehlbetrags nach § 789 ABGB ist für die Hinzurechnung von Schenkungen diese Rechenmethode heranzuziehen“.

## Sachverhalt

Die Erblasserin starb 2018 (genaues Datum im RIS anonymisiert) und hinterließ zwei Töchter. Ihrem Enkel (dem Beklagten, Sohn der zweiten Tochter) hatte sie
am 21. 11. 2014 ein Grundstück geschenkt, das beim Tod 180.370 Euro wert war. Der zweiten Tochter hatte sie zu Lebzeiten insgesamt 160.199,38 Euro
geschenkt. Der Reinnachlass von 14.731,87 Euro wurde der zweiten Tochter aufgrund eines Testaments eingeantwortet; die Klägerin (die erste Tochter) erhielt
daraus 3.682,96 Euro. Sie verlangte vom Enkel einen anteiligen Ausfall am Pflichtteil von 35.000 Euro. Der Enkel wandte ein, die Schenkung an ihn sei wegen
Ablaufs der Zweijahresfrist nicht zu berücksichtigen, und rechnete anders, nämlich den ganzen Reinnachlass nur von seinem „Schenkungspflichtteil“ abziehend.

## Wertungen des Gerichts

* Anzuwenden ist das ErbRÄG 2015, weil die Erblasserin nach dem 31. 12. 2016 starb, auch wenn die Schenkung vor dem 1. 1. 2017 lag (Rz 9).
* Der Enkel gehörte bei der Schenkung und beim Tod zum Kreis der Pflichtteilsberechtigten, es kommt nur noch auf die abstrakte Pflichtteilsberechtigung an
  (Rz 10); Vertrauensschutz steht nicht entgegen (Rz 11).
* Die Rechenmethode steht in § 787 Abs 1 ABGB: Schenkungen zuschlagen, davon die Pflichtteile ermitteln; so auch für den Fehlbetrag nach § 789 ABGB. Die vom
  Enkel gewünschte Methode hat im Wortlaut keinen Anhaltspunkt (Rz 12 und 13).

## Ergebnis

Spruch: Die Revision wird zurückgewiesen; die Vorinstanzen hatten der Klage stattgegeben. Die Zahlen stammen vom Erstgericht (Rz 4: erhöhte Verlassenschaft
355.301,25 Euro, Pflichtteil 88.825,31 Euro, Ausfall 74.093,44 Euro, Haftung des Enkels 52,96 %, begehrt waren 35.000 Euro); der OGH prüft nur die Methode
(Rz 12 und 13: Schenkungen zuschlagen, davon die Pflichtteile, so auch für den Fehlbetrag), die Zahlen bleiben unbeanstandet. Modell: Bemessungsgrundlage 355.301,25 Euro, Pflichtteil 88.825,31 Euro, Ausfall
74.093,44 Euro, Anteil des Enkels 39.240,85 Euro, also mehr als die begehrten 35.000 Euro. Modell und Gericht stimmen überein; die Zahlen der Vorinstanzen sind
aus dem RIS-Volltext (Rz 4) übernommen und werden vom OGH nicht eigens bestätigt.

## Verwendete Module

* `AustrianLawLean.ABGB.Schenkungsanrechnung`: `pruefeHinzurechnungPflichtteil`, `rechnePflichtteilMitSchenkung`, `Quote`.

## Nicht nachgerechnet

Die Vertrauensschutz-Erwägung zur Rückwirkung des ErbRÄG 2015, die Zulässigkeit der Revision (§ 502 ZPO), die Kosten, Zinsen (sA) und der Betrag, der von den
begehrten 35.000 Euro tatsächlich zugesprochen wurde (das Modell liefert den Anteil, nicht den Spruch auf den Klagebetrag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Praxisfall 8: OGH 2 Ob 166/20f, RS0133335 (unbefristete Hinzurechnung, Fehlbetrag nach § 789 ABGB) | `enkel_wie_entschieden`, `enkel_gegenstueck`

namespace AustrianLawLean.Praxisfaelle.PflichtteilSchenkung1

open AustrianLawLean.ABGB.Schenkungsanrechnung
open AustrianLawLean.ABGB.Erbrecht

/-- Reinnachlass in Cent: 14.731,87 Euro. -/
def reinnachlassCent : Nat := 1473187

/-- Geschenke an die zweite Tochter (160.199,38 Euro) und an den Enkel (180.370 Euro) zusammen, in Cent. -/
def geschenkeCent : Nat := 16019938 + 18037000

/-- Der Enkel war bei der Schenkung (2014) und beim Tod (2018) abstrakt pflichtteilsberechtigt; die Tage sind anonymisiert und mit dem
    kleinstmöglichen Abstand angesetzt (Schenkung 31. 12. 2014, Tod 1. 1. 2018, also über zwei Jahre). -/
def schenkungAnEnkel : SchenkungPflichtteil :=
  { empfaengerBeiSchenkungPflichtteilsberechtigt := true,
    empfaengerBeiTodPflichtteilsberechtigt := true,
    verlangenderDamalsBerechtigt782Abs2 := true,
    ausnahme784 := .keine,
    trotzAusnahmeVereinbart := false,
    opfer := ⟨⟨2014, 12, 31⟩, ⟨2018, 1, 1⟩, false⟩,
    anrechnungErlassen785 := false }

/-- Rechnung des Gerichts mit dem Modell: Pflichtteil der Tochter ein Viertel, Haftung des Enkels im Verhältnis seines Geschenks. -/
def rechnung : PflichtteilMitSchenkung :=
  rechnePflichtteilMitSchenkung reinnachlassCent 0 geschenkeCent 0 Quote.viertel none 18037000

/-- **Frage:** Ist die Schenkung an den Enkel trotz der mehr als zwei Jahre zurückliegenden Schenkung der Verlassenschaft hinzuzurechnen, und wie hoch sind erhöhte Verlassenschaft, Pflichtteil der Tochter, Ausfall und Anteil des Enkels? **Antwort:** Ja, die Schenkung ist unbefristet hinzuzurechnen (Enkel bei Schenkung und Tod pflichtteilsberechtigt, so der OGH in 2 Ob 166/20f); erhöhte Verlassenschaft 355.301,25 Euro, Pflichtteil 88.825,31 Euro, Ausfall 74.093,44 Euro, Haftung des Enkels 52,96 %, im Modell 39.240,85 Euro: das sind die Zahlen des Erstgerichts, deren Rechenmethode der OGH billigt, ohne sie selbst nachzurechnen. -/
theorem enkel_wie_entschieden :
    pruefeHinzurechnungPflichtteil schenkungAnEnkel false = .hinzuzurechnenUnbefristet783 ∧
    rechnung.bemessungsgrundlageCent = 35530125 ∧
    rechnung.erhoehterPflichtteilCent = 8882531 ∧
    rechnung.erhoehterPflichtteilCent - reinnachlassCent = 7409344 ∧
    rechnung.haftungGeschenknehmer789Cent = 3924085 := by
  decide

/-- **Frage:** Wäre die Schenkung nach zwei Jahren verfristet gewesen, wenn der Beschenkte bei der Schenkung noch nicht pflichtteilsberechtigt war? **Antwort:** Ja, dann wäre sie nur nach § 782 ABGB innerhalb der letzten zwei Jahre hinzuzurechnen und wäre nach mehr als zwei Jahren verfristet; das ist die Rechnung des Modells, die Aussage von RS0133335 ist die Gegenrichtung (unbefristet nur bei Berechtigung zu beiden Zeitpunkten). -/
theorem enkel_gegenstueck :
    pruefeHinzurechnungPflichtteil
      { schenkungAnEnkel with empfaengerBeiSchenkungPflichtteilsberechtigt := false } false
      = .verfristetUeberZweiJahre782 := by
  decide

end AustrianLawLean.Praxisfaelle.PflichtteilSchenkung1
