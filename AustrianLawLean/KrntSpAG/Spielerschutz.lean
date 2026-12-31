import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärnten: Spiel- und Glücksspielautomatengesetz, spielerschutzorientierter Spielverlauf (§ 15)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000248, geltende Fassung am 29. Dezember 2026.
Dokumentnummer: § 15 LKT40019970 (ab 10. Dezember 2024). Die Fassung davor (ab 6. Dezember 2012) ist nicht
Wortlaut-geprüft und ist nicht Gegenstand dieses Moduls.

Zitate (wörtlich, gekürzt mit …):
* **§ 15 Abs 1** (LKT40019970): „Ein spielerschutzorientierter Spielverlauf besteht bei Glücksspielautomaten in Automatensalons, unbeschadet der nach den glücksspielrechtlichen Bestimmungen des Bundes bestehenden Verpflichtungen, wenn a) die vermögenswerte Leistung des Spielers höchstens zehn Euro pro Spiel beträgt, b) die in Aussicht gestellten vermögenswerten Leistungen (Gewinne in Geld, Waren oder geldwerten Leistungen) 10 000 Euro pro Spiel nicht übersteigen, c) jedes Spiel zumindest eine Sekunde dauert und vom Spieler gesondert ausgelöst wird, …“
* **§ 15 Abs 1 lit g** (LKT40019970): „… der Glücksspielautomat nach zwei Stunden ununterbrochener Spieldauer eines Spielers nach Ablauf des bereits begonnen Spiels kein weiteres Spiel zulässt und das aktuelle Guthaben des Spielers auszahlt (Abkühlungsphase) …“
* **§ 15 Abs 3** (LKT40019970), Satz 2: „Die Gewinnausschüttungsquote muss, ausgehend von einer unendlichen Serie an Einzelspielen, innerhalb einer Bandbreite von 85 % bis 95 % liegen, und sie darf nur nach vorheriger Bekanntgabe an die Landesregierung geändert werden.“

## Lesarten

* **„besteht … wenn“.** Die Bedingungen a bis g sind nach dem Wortlaut alle zu erfüllen; das Modell verknüpft sie mit „und“.
* **Lit d, Ausnahme für Gewinnlinien.** Der Satz erlaubt Einsätze auf mehreren Gewinnlinien, wenn der Einsatz je Spiel
  den Höchsteinsatz nach lit a nicht übersteigt und der Höchstgewinn nach lit b nicht überschritten wird. Das Modell nimmt
  „keine parallel laufenden Spiele“ als Eingabe; wer sie beantwortet, berücksichtigt die Ausnahme (nicht berechnet).
* **Lit g, Zeitpunkt.** „nach zwei Stunden ununterbrochener Spieldauer“: Ab 120 Minuten wird das nächste Spiel nicht mehr
  zugelassen (das laufende Spiel wird zu Ende gespielt). Das Modell rechnet die Dauer in ganzen Minuten.
* **§ 15 Abs 3, „innerhalb einer Bandbreite von 85 % bis 95 %“.** Beide Grenzen gehören dazu; die Quote wird in
  Hundertstelprozent eingegeben (8500 bis 9500).
* **Geld in Cent.** Die Grenzen in Euro sind in Cent umgerechnet: zehn Euro sind 1 000 Cent, 10 000 Euro sind 1 000 000 Cent.

## Geltungsbeginn

Die Grenzen des § 15 Abs 1 gelten in der Fassung ab 10. Dezember 2024 (LKT40019970). Die Eingaben sind Beträge und Zeiten
der geltenden Fassung. Das Modell macht keine Aussage über Spielverläufe vor diesem Tag.

## Befunde

* **Ein Spiel mit elf Euro Einsatz ist nach § 15 Abs 1 lit a nie spielerschutzorientiert,** auch wenn alle anderen Bedingungen
  erfüllt sind (`spielerschutzOrientiert` ist dann `nein`, nicht `offen`).
* **Die Abkühlung beginnt nach 120 Minuten, nicht früher.** Bei 119 Minuten ist das nächste Spiel noch zulässig.
* **Die Quote ist eine Bandbreite, kein Mindestwert.** Eine Quote von 9 600 (96 %) steht entgegen, 8 500 nicht.

## Rechtsprechung

* Gesucht (31. Dezember 2026): VwGH-Rechtssätze zur Norm ‚Spiel- und GlücksspielautomatenG Krnt‘, 5 Treffer, alle zu Ro 2014/02/0026
  (§ 1 Abs 6 und § 9), keiner zu § 15. Die Entscheidungstexte und die Landesverwaltungsgerichte sind nicht abgefragt.
* Daraus folgt: keine höchstgerichtliche Auslegung des Spielerschutzes. Die Lesarten sind Lesarten des Wortlauts.

## Nicht modelliert

* § 15 Abs 1 lit d, Ausnahme für Einsätze auf mehreren Gewinnlinien: unter ‚Lesarten‘ genannt, nicht geprüft.
* § 15 Abs 1 lit e und f (Begleitspiele, Jackpots): nur als Eingaben, nicht aus der Spielbeschreibung berechnet.
* § 15 Abs 2 (entfällt) und Abs 4 (verbotene Spielinhalte): nicht modelliert.
* § 15 Abs 3 Satz 1 (Angabe der Quote an jedem Automaten) und Satz 3 (Gewinnchancen je für sich): nicht modelliert.
* § 15 Abs 3 Satz 2 („darf nur nach vorheriger Bekanntgabe an die Landesregierung geändert werden“): nicht modelliert; die Quote
  selbst ist die Prüfung der Bandbreite.
* § 15 Abs 5 (Einsicht in die deutsche Fassung der Spielbeschreibungen): nicht modelliert.
* Die Verweise des § 15 Abs 1 auf die glücksspielrechtlichen Bestimmungen des Bundes: nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 Abs 1 und 3 K-SGAG | `krnt_einsatz_ueber_zehn_euro_nein`, `krnt_abkuehlung_ab_120_minuten`

namespace AustrianLawLean.KrntSpAG

open AustrianLawLean.Grundlagen.Wertung

/-- Höchsteinsatz je Spiel in Cent (§ 15 Abs 1 lit a: zehn Euro). -/
def hoechsteinsatzCent : Nat := 1000

/-- Höchstgewinn je Spiel in Cent (§ 15 Abs 1 lit b: 10 000 Euro). -/
def hoechstgewinnCent : Nat := 1000000

/-- Mindestdauer eines Spiels in Sekunden (§ 15 Abs 1 lit c). -/
def mindestspieldauerSekunden : Nat := 1

/-- Dauer der ununterbrochenen Spielzeit in Minuten, nach der die Abkühlung greift (§ 15 Abs 1 lit g: zwei Stunden). -/
def abkuehlungMinuten : Nat := 120

/-- Untere und obere Grenze der Gewinnausschüttungsquote in Hundertstelprozent (§ 15 Abs 3: 85 % bis 95 %). -/
def quoteUntenHundertstel : Nat := 8500
def quoteObenHundertstel : Nat := 9500

/-- Einsatz je Spiel höchstens zehn Euro (lit a). -/
def einsatzOk (einsatzCent : Nat) : Wertung :=
  if einsatzCent ≤ hoechsteinsatzCent then .ja else .nein

/-- In Aussicht gestellte Leistungen je Spiel höchstens 10 000 Euro (lit b). -/
def gewinnOk (gewinnCent : Nat) : Wertung :=
  if gewinnCent ≤ hoechstgewinnCent then .ja else .nein

/-- Jedes Spiel dauert mindestens eine Sekunde (lit c). -/
def dauerOk (sekunden : Nat) : Wertung :=
  if mindestspieldauerSekunden ≤ sekunden then .ja else .nein

/-- Die Abkühlung greift: nach zwei Stunden ununterbrochener Spieldauer lässt der Automat kein weiteres Spiel zu (lit g).
`ja` ab 120 Minuten, sonst `nein`. -/
def abkuehlungFaellig (minuten : Nat) : Wertung :=
  if abkuehlungMinuten ≤ minuten then .ja else .nein

/-- Die Gewinnausschüttungsquote liegt innerhalb der Bandbreite von 85 % bis 95 % (§ 15 Abs 3, beide Grenzen eingeschlossen). -/
def quoteOk (quoteHundertstel : Nat) : Wertung :=
  if quoteUntenHundertstel ≤ quoteHundertstel ∧ quoteHundertstel ≤ quoteObenHundertstel then .ja else .nein

/-- Die Eingaben eines Spielverlaufs. Die Wertungen (lit d bis g) sind Eingaben der Spielbeschreibung. -/
structure Spielverlauf where
  /-- Einsatz je Spiel in Cent (lit a). -/
  einsatzCent : Nat
  /-- In Aussicht gestellte Leistungen je Spiel in Cent (lit b). -/
  gewinnCent : Nat
  /-- Dauer eines Spiels in Sekunden (lit c). -/
  sekunden : Nat
  /-- Jedes Spiel wird vom Spieler gesondert ausgelöst (lit c, zweiter Teil; Eingabe). -/
  gesondertAusgeloest : Wertung
  /-- Lit d ist erfüllt: keine parallel laufenden Spiele auf einem Automaten. Einsätze auf mehreren Gewinnlinien innerhalb der Grenzen der lit a und b
  sind erlaubt und kein Grund für `nein` (Eingabe). -/
  keineParallelSpiele : Wertung
  /-- Keine Einsatz- oder Gewinnsteigerung über die Höchstgrenzen (lit e). -/
  keineSteigerung : Wertung
  /-- Keine Jackpots (lit f). -/
  keineJackpots : Wertung
  /-- Der Automat hat die Abkühlungsphase nach lit g (Eingabe der Spielbeschreibung). -/
  abkuehlungVorhanden : Wertung

/-- Besteht ein spielerschutzorientierter Spielverlauf nach § 15 Abs 1 (alle Buchstaben a bis g)? Der Einsatz steht
zuerst, damit ein sicheres `nein` die Antwort auch bei offenen Eingaben bestimmt. -/
def Spielverlauf.spielerschutzOrientiert (s : Spielverlauf) : Wertung :=
  Wertung.und (einsatzOk s.einsatzCent)
    (Wertung.und (gewinnOk s.gewinnCent)
      (Wertung.und (Wertung.und (dauerOk s.sekunden) s.gesondertAusgeloest)
        (Wertung.und s.keineParallelSpiele
          (Wertung.und s.keineSteigerung
            (Wertung.und s.keineJackpots s.abkuehlungVorhanden)))))

/-- Ein Einsatz von mehr als zehn Euro je Spiel ist nie spielerschutzorientiert, auch bei offenen übrigen Eingaben. -/
theorem krnt_einsatz_ueber_zehn_euro_nein (s : Spielverlauf) (h : hoechsteinsatzCent < s.einsatzCent) :
    s.spielerschutzOrientiert = .nein := by
  have hn : ¬ s.einsatzCent ≤ hoechsteinsatzCent := by omega
  unfold Spielverlauf.spielerschutzOrientiert einsatzOk
  simp [hn, Wertung.und]

/-- Die Grenzen des Einsatzes: 1 000 Cent ist zulässig, 1 001 Cent nicht. -/
theorem krnt_einsatz_grenze : einsatzOk 1000 = .ja ∧ einsatzOk 1001 = .nein := by
  decide

/-- Die Grenzen des Gewinns: 10 000 Euro sind zulässig, ein Cent mehr nicht. -/
theorem krnt_gewinn_grenze : gewinnOk 1000000 = .ja ∧ gewinnOk 1000001 = .nein := by
  decide

/-- Die Abkühlung greift bei 120 Minuten, nicht bei 119. -/
theorem krnt_abkuehlung_ab_120_minuten : abkuehlungFaellig 119 = .nein ∧ abkuehlungFaellig 120 = .ja := by
  decide

/-- Die Quote: 84,99 % ist nicht zulässig, 85 % und 95 % sind es, 95,01 % nicht. -/
theorem krnt_quote_bandbreite :
    quoteOk 8499 = .nein ∧ quoteOk 8500 = .ja ∧ quoteOk 9500 = .ja ∧ quoteOk 9501 = .nein := by
  decide

/-- Beispiel: 50 000 Euro in Aussicht gestellt (lit b verletzt), sonst alles erfüllt: nein. -/
example : (Spielverlauf.mk 100 5000000 3 .ja .ja .ja .ja .ja).spielerschutzOrientiert = .nein := by
  decide

/-- Beispiel: ein Spiel mit 50 Cent Einsatz, 2 000 Cent Gewinn und 3 Sekunden, alle Eingaben erfüllt: ja. -/
example : (Spielverlauf.mk 50 2000 3 .ja .ja .ja .ja .ja).spielerschutzOrientiert = .ja := by
  decide

/-- Beispiel: gleicher Spielverlauf, aber die Abkühlung ist nicht geprüft: offen. -/
example : (Spielverlauf.mk 50 2000 3 .ja .ja .ja .ja .offen).spielerschutzOrientiert = .offen := by
  decide

end AustrianLawLean.KrntSpAG
