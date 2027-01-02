import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Elektrizitaet.Erloeschen

/-!
# Steiermärkisches Elektrizitätswirtschafts- und -organisationsgesetz 2005: Genehmigungspflicht und Erlöschen (§ 5 Abs 1 und 2, § 17 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Elektrizitätswirtschafts- und -organisationsgesetz 2005 (StmkElWOG 2005),
Gesetzesnummer 20000343, Gesamtfassung am 2. Jänner 2027. Dokumentnummern: § 5 `LST40031050` (in Fassung seit 15. Juli 2023; davor
30. Juni 2022 bis 14. Juli 2023 und ältere), § 17 `LST40029492` (seit 30. Juni 2022; davor 21. März 2018 bis
29. Juni 2022 und ältere). Vor dem jeweiligen Fassungsdatum gibt das Modell `offen` aus; von den älteren Fassungen ist nur die letzte des § 17 gelesen.

Zitate (Wortlaut der Gesamtfassung):
* **§ 5 Abs 1:** „Die Errichtung, wesentliche Änderung und der Betrieb einer Erzeugungsanlage mit einer installierten elektrischen
  Engpassleistung von mehr als 500 Kilowatt bedarf, soweit sich aus Abs. 2 nichts anderes ergibt, nach Maßgabe der folgenden
  Bestimmungen dieses Hauptstückes einer elektrizitätsrechtlichen Genehmigung.“
* **§ 5 Abs 2 Z 5:** „Photovoltaikanlagen mit einer installierten elektrischen Engpassleistung von weniger als 1 000 kW p und die mit diesen Anlagen zusammenhängenden Speicheranlagen.“ Z 1 bis 4: abfall-, verkehrs-, berg- oder gewerberechtliche Anlagen, mobile Anlagen,
  Wärme-Kesselanlagen und Kabelleitungen.
* **§ 17 Abs 1 Z 1:** „die Fertigstellung und die Inbetriebnahme bei der Behörde nicht innerhalb von fünf Jahren nach rechtskräftiger
  Erteilung der Genehmigung schriftlich angezeigt werden (§ 11 Abs. 8),“; Z 2: „der Betrieb der gesamten Erzeugungsanlage durch mehr als
  fünf Jahre unterbrochen ist oder“; Z 3: „der Behörde gegenüber schriftlich durch die Bewilligungsinhaberin/den Bewilligungsinhaber eine
  Verzichtserklärung abgegeben wird.“
* **§ 17 Abs 2:** „Die Behörde hat eine Frist gemäß Abs. 1 auf Grund eines vor Ablauf dieser Fristen gestellten Antrages zu verlängern,
  wenn es Art und Umfang des Vorhabens erfordert oder die Fertigstellung oder die Inbetriebnahme des Vorhabens unvorhergesehenen
  Schwierigkeiten begegnet. Durch den Antrag wird der Ablauf der Frist bis zur Entscheidung gehemmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten und Annahmen:**
* „Engpassleistung“ in § 5 Abs 1 (kW) und „kWp“ in Abs 2 Z 5 sind dieselbe Größe; das Modell rechnet in ganzen kW.
* Die Photovoltaik-Befreiung gilt nur für Anlagen unter 1 000 kWp. Bei 1 000 kWp selbst gilt sie nicht (der Text sagt „weniger als“).
* § 5 Abs 2 Z 1 bis 4 sind Eingabe `ausnahme` (nicht gelesen). Die Speicher nach Z 5 sind mit der PV-Anlage befreit; das Modell
  übernimmt die Zugehörigkeit als Eingabe und prüft sie nicht.
* § 17 Abs 2 verlängert auf Antrag, der vor Fristablauf gestellt sein muss, und „hat … zu verlängern“. Ein anhängiger Antrag
  (`anhaengig`) hemmt die Frist bis zur Entscheidung: `nein`. Über den Antrag ist entschieden (`entschieden`: Verlängerung bewilligt oder Antrag
  abgewiesen): `offen`, weil die Hemmung oder die Verlängerung das Ende verschiebt und das neue Ende nicht bekannt ist.
* § 17 Abs 1 Z 2 zählt „durch mehr als fünf Jahre unterbrochen ist“ ab dem Beginn der Unterbrechung (`Elektrizitaet.Erloeschen`).
* Ab dem 1. Jänner 2027 gilt für erneuerbare Anlagen das EABG; `erneuerbar` nicht `nein` ergibt `offen` bei `genehmigungspflicht`. Erlöschen
  und Strafen sind für erneuerbare Anlagen nicht gesperrt (nicht geprüft).

## Geltungsbeginn

Vor dem 15. Juli 2023 gibt `genehmigungspflicht` `offen` aus, vor dem 30. Juni 2022 ebenso `erloschen17`. In der Fassung davor
(21. März 2018 bis 29. Juni 2022, im RIS gelesen) lauteten die heutigen Z 1 und Z 2 gleich (damals Z 1 und Z 3). War die Frist schon vor dem
21. März 2018 um, stehen Erlöschen und Fortbestand nicht fest (`offen`), weil die Fassung von 2005 nicht gelesen ist.
Wurde die Genehmigung vor dem 30. Juni 2022 rechtskräftig, antwortet `erloschen17` nie `nein`: Sie kann nach der früheren Z 2 erloschen sein.

## Befunde

* **Eine Photovoltaikanlage zwischen 500 und 1 000 kWp ist nicht genehmigungspflichtig (`genehmigungspflicht`).** Das liegt an Abs 2
  Z 5 und nicht an Abs 1; der Grenzwert für PV ist damit doppelt so groß wie für andere Anlagen, die nach Abs 1 mit 500 kW beginnen.
* **Bei 1 000 kWp (PV) gilt die Genehmigungspflicht**, bei 999 kWp nicht. Das ist die Grenze, an der ein Befund am genauesten sein muss.
* **Das Erlöschen nach Z 1 ist `ja` nur, wenn weder Anzeige noch anhängiger Antrag noch bewilligte Verlängerung vorliegt.** Vor dem
  Fristende bleibt es `nein`.

## Nicht modelliert

* § 5 Abs 3 (wesentliche Änderungen, Repowering, Bestätigung nach § 6 Abs 2a) und Abs 4 (Änderung des Anlagencharakters).
* §§ 6 bis 16 (Antrag, Parteien, Genehmigungsvoraussetzungen, Auflassung); § 11 Abs 8 (Anzeige der Fertigstellung): nur als Eingabe
  `angezeigt` im Erlöschen.
* Die frühere Z 2 des § 17 Abs 1 (bis 29. Juni 2022): Erlöschen, wenn der Betrieb nicht innerhalb eines Jahres nach Rechtskraft der
  Betriebsgenehmigung aufgenommen wurde. Eine ältere Genehmigung kann schon danach erloschen sein (`erloschen17`: `offen` statt `nein`).
* § 17 Abs 1 Z 3 (Verzicht) als Eingabe; § 17 Abs 4 (Vorkehrungen bei Betriebsunterbrechung, Anzeigepflicht nach einem Monat) und Abs 5.
* § 19a (Enteignung) und § 20 bis 20a (Netzzugang, Regelzonen): nicht berührt.
* Die Verordnung über die Einbeziehung weiterer Stadtteile in das Schutzgebiet nach dem Grazer Altstadterhaltungsgesetz 2008
  (Steiermark, Gesetzesnummer 20001516) und die Steiermärkische Beschleunigungsgebietsverordnung (20001953): im Volltext nicht gelesen;
  ob sie Erzeugungsanlagen in diesen Gebieten berühren, prüft das Modell nicht.

## Rechtsprechung

* VwGH 5. 5. 2022, Ra 2020/04/0132 (ECLI:AT:VWGH:2022:RA2020040132.L01), zur damaligen Z 3 des § 17 Abs 1 (heute Z 2): Die
  Genehmigung erlischt nicht schon mit dem Untergang oder Abbruch der Anlage, sondern erst nach fünf Jahren Unterbrechung
  (`stmk_erloeschen_fristen`).
-/

-- Modultabelle: §§ 5 und 17 StmkElWOG 2005 (Genehmigungspflicht über 500 kW, PV-Befreiung unter 1 000 kWp, Erlöschen nach fünf Jahren) | `stmk_genehmigung_pv`, `stmk_erloeschen_fristen`

namespace AustrianLawLean.StmkElWOG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Elektrizitaet.Erloeschen

/-- Beginn der Fassung von § 5 (15. Juli 2023). -/
def fassungAb5 : Datum := ⟨2023, 7, 15⟩

/-- Beginn der Fassung von § 17 (30. Juni 2022). -/
def fassungAb17 : Datum := ⟨2022, 6, 30⟩

/-- Beginn der vorigen Fassung von § 17 (21. März 2018); ihre Z 1 und Z 3 lauten wie heute Z 1 und Z 2. -/
def vorfassungAb17 : Datum := ⟨2018, 3, 21⟩

/-- § 5 Abs 1 und 2: genehmigungspflichtig, wenn die Engpassleistung (ganze kW) mehr als 500 beträgt. Photovoltaik unter 1 000 kWp ist
    nach Abs 2 Z 5 befreit (`photovoltaik` = ja). `ausnahme`: Abs 2 Z 1 bis 4. -/
def genehmigungspflichtLeistung (kw : Nat) (photovoltaik : Bool) (ausnahme : Wertung) : Wertung :=
  if kw ≤ 500 then nein
  else if photovoltaik && decide (kw < 1000) then nein
  else nicht ausnahme

/-- Ab dem 1. Jänner 2027 bestimmt das Erneuerbaren-Ausbau-Beschleunigungsgesetz den Geltungsbereich für Anlagen aus erneuerbarer
    Energie; das Modell prüft das nicht und gibt für erneuerbare Anlagen `offen` aus. -/
def eabgAb : Datum := ⟨2027, 1, 1⟩

/-- `genehmigungspflichtLeistung` für das Datum `stichtag`; vor dem 15. Juli 2023 `offen`; ab 1. Jänner 2027 bei erneuerbaren Anlagen
    (`erneuerbar` nicht `nein` oder `photovoltaik`) `offen`. -/
def genehmigungspflicht (stichtag : Datum) (kw : Nat) (photovoltaik : Bool) (erneuerbar ausnahme : Wertung) : Wertung :=
  if Datum.le fassungAb5 stichtag then
    (if Datum.le eabgAb stichtag && (photovoltaik || !(erneuerbar = nein)) then offen
     else genehmigungspflichtLeistung kw photovoltaik ausnahme)
  else offen

/-- § 17 Abs 1 Z 1: Fertigstellung und Inbetriebnahme nicht innerhalb von fünf Jahren nach Rechtskraft angezeigt. `anhaengig`: ein
    vor Fristablauf gestellter Verlängerungsantrag ist noch nicht entschieden (hemmt die Frist, Abs 2). -/
def erloeschenZ1 (rechtskraft stichtag : Datum) (angezeigt anhaengig entschieden : Wertung) : Wertung :=
  if Datum.le fassungAb17 stichtag then
    nurAb vorfassungAb17 (rechtskraft.plusJahre 5) (erloschenNachFrist rechtskraft 5 stichtag (oder angezeigt anhaengig) entschieden)
  else offen

/-- § 17 Abs 1 Z 2: der Betrieb der gesamten Anlage ist durch mehr als fünf Jahre unterbrochen (`seit`: Beginn der Unterbrechung;
    `wiederBetrieb`: bis zum Fristende wieder in Betrieb). -/
def erloeschenZ2 (seit stichtag : Datum) (wiederBetrieb anhaengig entschieden : Wertung) : Wertung :=
  if Datum.le fassungAb17 stichtag then
    nurAb vorfassungAb17 (seit.plusJahre 5) (erloschenNachFrist seit 5 stichtag (oder wiederBetrieb anhaengig) entschieden)
  else offen

/-- § 17 Abs 1 insgesamt: erloschen nach Z 1 oder Z 2, oder mit Verzichtserklärung (Z 3, `verzicht`). `seit` ist `none`, wenn der Betrieb nie unterbrochen war.
    Ist die Genehmigung vor dem 30. Juni 2022 rechtskräftig geworden, tritt `offen` an die Stelle von `nein`: Die frühere Z 2
    (Betriebsaufnahme binnen eines Jahres nach der Betriebsgenehmigung) ist nicht gebaut. -/
def erloschen17 (rechtskraft : Datum) (seit : Option Datum) (stichtag : Datum)
    (angezeigt wiederBetrieb verzicht anhaengig1 entschieden1 anhaengig2 entschieden2 : Wertung) : Wertung :=
  if Datum.le fassungAb17 stichtag then
    oder (oder (erloeschenZ1 rechtskraft stichtag angezeigt anhaengig1 entschieden1)
               (seitEreignis seit (fun d => erloeschenZ2 d stichtag wiederBetrieb anhaengig2 entschieden2)))
         (oder verzicht (if Datum.lt rechtskraft fassungAb17 then offen else nein))
  else offen

/-! ## Beispiele -/

/-- Leistung an der Schwelle: 500 kW nicht genehmigungspflichtig, 501 kW schon (ohne Ausnahme). -/
example : genehmigungspflichtLeistung 500 false offen = nein := by decide
example : genehmigungspflichtLeistung 501 false nein = ja := by decide

/-- Photovoltaik: 999 kWp befreit, 1000 kWp nicht mehr. -/
example : genehmigungspflichtLeistung 999 true nein = nein := by decide
example : genehmigungspflichtLeistung 1000 true nein = ja := by decide

/-- Eine bewilligte Ausnahme nach Abs 2 Z 1 bis 4 nimmt eine große Anlage heraus. -/
example : genehmigungspflichtLeistung 800 false ja = nein := by decide

/-- Vor dem 15. Juli 2023 gibt es kein Ergebnis. -/
example : genehmigungspflicht ⟨2023, 7, 14⟩ 10000 false nein nein = offen := by decide
example : genehmigungspflicht ⟨2023, 7, 15⟩ 10000 false nein nein = ja := by decide

/-- Ab 2027 ist eine Photovoltaikanlage immer `offen`. -/
example : genehmigungspflicht ⟨2027, 1, 1⟩ 10000 true nein nein = offen := by decide

/-- Erlöschen Z 1: Rechtskraft am Mittwoch 10. Jänner 2024; das Fünfjahresende ist Mittwoch 10. Jänner 2029. -/
example : erloeschenZ1 ⟨2024, 1, 10⟩ ⟨2029, 1, 10⟩ nein nein nein = nein := by decide
example : erloeschenZ1 ⟨2024, 1, 10⟩ ⟨2029, 1, 11⟩ nein nein nein = ja := by decide
example : erloeschenZ1 ⟨2024, 1, 10⟩ ⟨2029, 1, 11⟩ ja nein nein = nein := by decide
/-- War die Frist vor dem 21. März 2018 um, steht ein Erlöschen nicht fest. -/
example : erloeschenZ1 ⟨2013, 3, 20⟩ ⟨2026, 1, 2⟩ nein nein nein = offen ∧
    erloeschenZ1 ⟨2013, 3, 21⟩ ⟨2026, 1, 2⟩ nein nein nein = ja := by decide +kernel

/-- Ein anhängiger Verlängerungsantrag hemmt die Frist: nach dem Fristende noch nicht erloschen. -/
example : erloeschenZ1 ⟨2024, 1, 10⟩ ⟨2029, 1, 11⟩ nein ja nein = nein := by decide

/-- Ganzes Erlöschen: die Verzichtserklärung (Z 3) genügt allein; die Unterbrechung nach Z 2 ohne Wiederaufnahme auch. -/
example : erloschen17 ⟨2022, 6, 30⟩ none ⟨2026, 1, 1⟩ ja ja nein nein nein nein nein = nein := by decide
/-- Rechtskraft vor dem 30. Juni 2022: Das Erlöschen nach der früheren Z 2 ist nicht geprüft, daher `offen`. -/
example : erloschen17 ⟨2022, 6, 29⟩ none ⟨2026, 1, 1⟩ ja ja nein nein nein nein nein = offen := by decide
example : erloschen17 ⟨2020, 5, 20⟩ (some ⟨2020, 5, 20⟩) ⟨2026, 1, 1⟩ ja nein nein nein nein nein nein = ja := by decide
example : erloschen17 ⟨2020, 5, 20⟩ (some ⟨2020, 5, 20⟩) ⟨2026, 1, 1⟩ ja ja ja nein nein nein nein = ja := by decide

/-- Eine Photovoltaikanlage ohne andere Ausnahme ist genau ab 1 000 kWp genehmigungspflichtig. -/
theorem stmk_genehmigung_pv (kw : Nat) : genehmigungspflichtLeistung kw true nein = ja ↔ 1000 ≤ kw := by
  unfold genehmigungspflichtLeistung
  by_cases h1 : kw ≤ 500
  · simp [h1]; omega
  · by_cases h2 : kw < 1000
    · simp [h1, h2]
    · simp [h1, h2, nicht]; omega

/-- Nach VwGH 5. 5. 2022, Ra 2020/04/0132 (ECLI:AT:VWGH:2022:RA2020040132.L01), ergangen zur damaligen Z 3 und hier auf die
    heutige Z 2 angewandt: Der Untergang der Einrichtungen allein lässt die Genehmigung nicht erlöschen. Bis fünf Jahre nach
    Beginn der Unterbrechung ergibt die Regel nie `ja`. -/
theorem stmk_erloeschen_fristen (seit stichtag : Datum) (anhaengig entschieden : Wertung)
    (h : Datum.le stichtag (seit.plusJahre 5) = true) :
    erloeschenZ2 seit stichtag nein anhaengig entschieden ≠ ja := by
  unfold erloeschenZ2 nurAb
  rw [erloschen_nicht_vor_fristende _ _ _ _ _ h]
  split <;> (try split) <;> simp

end AustrianLawLean.StmkElWOG
