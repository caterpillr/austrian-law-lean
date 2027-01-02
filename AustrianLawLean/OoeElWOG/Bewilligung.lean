import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Elektrizitaet.Erloeschen

/-!
# Oö. Elektrizitätswirtschafts- und -organisationsgesetz 2006: Bewilligungspflicht und Erlöschen (§ 6 Abs 1 und 2, § 16 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Elektrizitätswirtschafts- und -organisationsgesetz 2006 (Oö. ElWOG 2006), Gesetzesnummer
20000397, Gesamtfassung am 2. Jänner 2027. Dokumentnummern: § 6 `LOO40025542` (in Fassung seit 22. November 2024; davor
21. Dezember 2022 bis 21. November 2024, 20. April 2022 bis 20. Dezember 2022, 23. Juni 2018
bis 19. April 2022 und ältere), § 16 `LOO40018838` (seit 23. Juni 2018; davor 30. August 2008 bis 22. Juni 2018).
Vor dem jeweiligen Fassungsdatum geben die Funktionen `offen`; von den früheren Fassungen ist nur die letzte des § 16 gelesen.

Zitate (Wortlaut der Gesamtfassung):
* **§ 6 Abs 1:** „Die Errichtung, wesentliche Änderung und der Betrieb von Stromerzeugungsanlagen bedürfen einer
  elektrizitätsrechtlichen Bewilligung.“
* **§ 6 Abs 2 Z 1:** „Wasserkraftanlagen mit einer installierten Engpassleistung bis 400 kW;“
* **§ 6 Abs 2 Z 1a:** „Photovoltaikanlagen mit einer installierten Engpassleistung bis 1.000 kW und Photovoltaikanlagen auf bestehenden
  oder künftigen künstlichen Strukturen, mit Ausnahme künstlicher Wasserflächen, sofern das Hauptziel dieser künstlichen Strukturen nicht
  in der Erzeugung von Solarenergie besteht;“
* **§ 6 Abs 2 Z 1b:** „Energiespeicheranlagen, die nicht Nebenanlagen zu einer anderen Stromerzeugungsanlage darstellen, bis zu einer
  netzwirksamen Leistung am Netzanschlusspunkt von 1.000 kW;“
* **§ 6 Abs 2 Z 2:** „sonstige Stromerzeugungsanlagen mit einer installierten Engpassleistung bis zu 5 kW;“
* **§ 6 Abs 2 Z 2a:** „Stromerzeugungsanlagen, die ausschließlich zur Reserveversorgung bestimmt sind, mit einer installierten
  Engpassleistung bis 400 kW;“
* **§ 16 Abs 1 Z 1:** „die Fertigstellung der Stromerzeugungsanlage nicht innerhalb von fünf Jahren nach Rechtskraft der Bewilligung
  angezeigt wird oder“; Z 2: „der regelmäßige Betrieb nicht innerhalb eines Jahres nach Fertigstellung der Stromerzeugungsanlage
  aufgenommen wird oder“; Z 3: „der Betrieb der gesamten Stromerzeugungsanlage durch mehr als fünf Jahre unterbrochen wird oder“.
* **§ 16 Abs 2:** „Die Behörde hat eine Frist gemäß Abs. 1 auf Grund eines vor Ablauf dieser Frist gestellten Antrags zu verlängern, wenn
  es Art und Umfang des Vorhabens erfordern oder die Fertigstellung oder die Inbetriebnahme des Vorhabens unvorhergesehenen
  Schwierigkeiten begegnet. Durch den Antrag wird der Ablauf der Frist bis zur Entscheidung gehemmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten und Annahmen:**
* Die Größengrenzen sind in ganzen kW; bei Speichern (Z 1b) misst der Text die netzwirksame Leistung am Netzanschlusspunkt, nicht die Engpassleistung. Bei Photovoltaik steht in Z 1a eine zweite Befreiung ohne Größengrenze
  („auf … künstlichen Strukturen“): sie ist Eingabe `aufStruktur`, weil der Text die Strukturen nicht näher bestimmt.
* Speicher gelten als befreit nur, wenn sie keine Nebenanlage sind. Das Modell nimmt `art = speicher` nur für selbständige
  Speicheranlagen an; die Prüfung der Nebenanlage liegt beim Aufrufer.
* Z 3 bis 6 (Krankenanstalten, Bergrecht, Gewerberecht, Leitungsanlagen) sind als Eingabe `ausnahme` übernommen, nicht gelesen.
* Die Frist des § 16 Abs 1 Z 2 beginnt mit der Fertigstellung (Z 1), die des Z 3 mit dem Beginn der Unterbrechung; das Modell rechnet
  die Fristen mit `Elektrizitaet.Erloeschen`.
* Ab dem 1. Jänner 2027 gilt für erneuerbare Anlagen das Erneuerbaren-Ausbau-Beschleunigungsgesetz (EABG); ob das Landesgesetz daneben
  gilt, hat das Modell nicht geprüft: `erneuerbar` nicht `nein` ergibt `offen`. Die Erlöschensregeln und Strafen sind nicht so gesperrt.
* § 16 Abs 2 sagt „hat … zu verlängern“ bei einem Antrag vor Fristablauf. Ein anhängiger Antrag (`anhaengig`) hemmt die Frist bis zur
  Entscheidung: das Modell rechnet ihn als erledigt, also `nein`. Über den Antrag ist entschieden (`entschieden`: Verlängerung bewilligt oder Antrag
  abgewiesen): `offen`, weil die Hemmung oder die Verlängerung das Ende verschiebt und das neue Ende nicht bekannt ist.

## Geltungsbeginn

Vor dem 22. November 2024 gibt `bewilligungspflicht` `offen` aus, vor dem 23. Juni 2018 ebenso `erloschen` (§ 16). In der Fassung davor
(30. August 2008 bis 22. Juni 2018, im RIS gelesen) kam es nach Z 1 auf die Fertigstellung selbst an, nicht auf ihre Anzeige; Z 2 und Z 3
lauteten gleich. War die Frist der Z 1 schon vor dem 23. Juni 2018 um, stehen Erlöschen und Fortbestand deshalb nicht fest (`offen`), ebenso bei Z 2
und Z 3, wenn sie vor dem 30. August 2008 um war.

## Befunde

* **Bewilligungsfrei ist ein Teil der Anlagen nach Größe, nicht alle (`bewilligungspflicht`).** Eine Wasserkraftanlage mit 401 kW braucht
  eine Bewilligung, eine PV-Anlage bis 1000 kW nicht. Bei einer sonstigen Stromerzeugungsanlage endet die Befreiung schon bei 5 kW.
* **Die Befreiung nach Größe schlägt die offene Ausnahme:** Steht die Anlage in einer befreiten Gruppe, ist das Ergebnis `nein`, auch
  wenn die Z 3 bis 6 offen sind. Das ist die Reihenfolge „feststehend schlägt offen“.
* **Befreit heißt nicht ohne Pflicht:** Abs 3 verlangt, dass die Voraussetzungen des § 12 Abs 1 Z 1 bis 3 auch bei befreiten Anlagen
  gelten; Abs 4 verlangt das Einvernehmen mit dem Netzbetreiber. Das Modell sagt nur, ob eine Bewilligung nötig ist.
* **Das Erlöschen nach Fristablauf ist `ja` nur, wenn kein Antrag anhängig und keine Verlängerung bewilligt ist.** Ein anhängiger
  Antrag hemmt die Frist (`nein`); eine bewilligte Verlängerung gibt `offen`.

## Nicht modelliert

* § 6 Abs 3 bis 5 (Voraussetzungen, Einvernehmen mit dem Netzbetreiber, wesentliche Änderung), § 7 bis § 15 (Verfahren, Parteien,
  Nachbarn, Mindestabstände), § 12 Abs 5 (gesetzte Fertigstellungsfrist: Eingabe `frist12`, nicht gelesen), § 18 (Betriebsbewilligung),
  § 19 und 20 (Herstellung des gesetzmäßigen Zustands, Sicherheitsmaßnahmen).
* § 16 Abs 1 Z 4 und Z 5 (Frist nach § 12 Abs 5, dauerhafte Einstellung): Eingaben `frist12` und `einstellung`.
* Die Übergangsbestimmungen des § 65 (Bewilligungen nach dem Oö. ElWOG 2001 gelten weiter): nicht modelliert; sie betreffen ältere
  Anlagen und sind bei jeder Anlage vor 2006 gesondert zu prüfen.
-/

-- Modultabelle: §§ 6 und 16 Oö. ElWOG 2006 (Bewilligungspflicht nach Größe und Art, Erlöschen der Bewilligung) | `ooe_bewilligung_frei`, `ooe_erloeschen_frist`

namespace AustrianLawLean.OoeElWOG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Elektrizitaet.Erloeschen

/-- Beginn der Fassung von § 6 (22. November 2024). -/
def fassungAb6 : Datum := ⟨2024, 11, 22⟩

/-- Beginn der Fassung von § 16 (23. Juni 2018). -/
def fassungAb16 : Datum := ⟨2018, 6, 23⟩

/-- Beginn der vorigen Fassung von § 16 (30. August 2008); ihre Z 2 und Z 3 lauten wie heute. -/
def vorfassungAb16 : Datum := ⟨2008, 8, 30⟩

/-- Die Arten von Stromerzeugungsanlagen, die § 6 Abs 2 nach Größe befreit. -/
inductive Art where
  | wasserkraft
  | photovoltaik
  | speicher
  | reserve
  | sonstige
  deriving DecidableEq, Repr

/-- Größengrenze in kW für die Befreiung nach Art (§ 6 Abs 2 Z 1, 1a, 1b, 2 und 2a): Wasserkraft 400, PV 1000, Speicher 1000,
    Reserve 400, sonstige 5. -/
def schwelleKW : Art → Nat
  | .wasserkraft => 400
  | .photovoltaik => 1000
  | .speicher => 1000
  | .reserve => 400
  | .sonstige => 5

/-- Befreit nach Größe: höchstens die Grenze der Art (ganze kW). -/
def befreitNachGroesse (art : Art) (kw : Nat) : Bool := decide (kw ≤ schwelleKW art)

/-- Ab dem 1. Jänner 2027 bestimmt das Erneuerbaren-Ausbau-Beschleunigungsgesetz den Geltungsbereich für Anlagen aus erneuerbarer
    Energie (vgl. `Elektrizitaet/Strafrahmen`); das Modell prüft das nicht und gibt für erneuerbare Anlagen `offen` aus. -/
def eabgAb : Datum := ⟨2027, 1, 1⟩

/-- § 6 Abs 1 und 2: Bewilligungspflicht für die Errichtung, wesentliche Änderung oder den Betrieb. `erneuerbar`: Anlage aus erneuerbarer
    Energie (ab 1. Jänner 2027 `offen`, wenn nicht `nein`; Wasserkraft und Photovoltaik zählen immer als erneuerbar); `aufStruktur`: Photovoltaik auf künstlichen Strukturen (Z 1a zweiter
    Halbsatz); `ausnahme`: Z 3 bis 6, nicht geprüft. Vor dem 22. November 2024 `offen`. -/
def bewilligungspflicht (stichtag : Datum) (art : Art) (kw : Nat) (erneuerbar aufStruktur ausnahme : Wertung) : Wertung :=
  if Datum.le fassungAb6 stichtag then
    (if Datum.le eabgAb stichtag && (art = .wasserkraft || art = .photovoltaik || !(erneuerbar = nein)) then offen
     else if befreitNachGroesse art kw then nein
     else if art = .photovoltaik then und (nicht aufStruktur) (nicht ausnahme)
     else nicht ausnahme)
  else offen

/-- § 16 Abs 1 Z 1: die Fertigstellung ist nicht innerhalb von fünf Jahren nach Rechtskraft angezeigt. `anhaengig`: ein vor Fristablauf
    gestellter Verlängerungsantrag ist noch nicht entschieden (hemmt die Frist, Abs 2); `entschieden`: über
    einen solchen Antrag ist entschieden (bewilligt oder abgewiesen). -/
def erloeschenZ1 (rechtskraft stichtag : Datum) (fertigAngezeigt anhaengig entschieden : Wertung) : Wertung :=
  if Datum.le fassungAb16 stichtag then
    nurAb fassungAb16 (rechtskraft.plusJahre 5) (erloschenNachFrist rechtskraft 5 stichtag (oder fertigAngezeigt anhaengig) entschieden)
  else offen

/-- § 16 Abs 1 Z 2: der regelmäßige Betrieb wird nicht innerhalb eines Jahres nach der Fertigstellung aufgenommen. -/
def erloeschenZ2 (fertig stichtag : Datum) (aufgenommen anhaengig entschieden : Wertung) : Wertung :=
  if Datum.le fassungAb16 stichtag then
    nurAb vorfassungAb16 (fertig.plusJahre 1) (erloschenNachFrist fertig 1 stichtag (oder aufgenommen anhaengig) entschieden)
  else offen

/-- § 16 Abs 1 Z 3: der Betrieb der gesamten Anlage ist durch mehr als fünf Jahre unterbrochen (Beginn der Unterbrechung `seit`,
    `wiederBetrieb`: bis zum Fristende wieder in Betrieb). -/
def erloeschenZ3 (seit stichtag : Datum) (wiederBetrieb anhaengig entschieden : Wertung) : Wertung :=
  if Datum.le fassungAb16 stichtag then
    nurAb vorfassungAb16 (seit.plusJahre 5) (erloschenNachFrist seit 5 stichtag (oder wiederBetrieb anhaengig) entschieden)
  else offen

/-- § 16 Abs 1 insgesamt: erloschen, wenn Z 1 bis Z 3 gelten oder Z 4 (`frist12`: Frist des § 12 Abs 5 abgelaufen) oder Z 5
    (`einstellung`: dauerhafte Einstellung angezeigt). `fertig` und `seit` sind `none`, wenn die Anlage nicht
    fertig geworden oder der Betrieb nie unterbrochen war. -/
def erloschen (rechtskraft : Datum) (fertig seit : Option Datum) (stichtag : Datum)
    (fertigAngezeigt aufgenommen wiederBetrieb frist12 einstellung : Wertung)
    (anhaengig1 entschieden1 anhaengig2 entschieden2 anhaengig3 entschieden3 : Wertung) : Wertung :=
  if Datum.le fassungAb16 stichtag then
    oder (oder (oder (oder (erloeschenZ1 rechtskraft stichtag fertigAngezeigt anhaengig1 entschieden1)
                           (seitEreignis fertig (fun d => erloeschenZ2 d stichtag aufgenommen anhaengig2 entschieden2)))
                      (seitEreignis seit (fun d => erloeschenZ3 d stichtag wiederBetrieb anhaengig3 entschieden3)))
                 frist12)
          einstellung
  else offen

/-! ## Beispiele -/

/-- Ein anhängiger Antrag zu Z 1 hemmt die Unterbrechungsfrist der Z 3 nicht. -/
example : erloschen ⟨2019, 1, 10⟩ (some ⟨2019, 1, 10⟩) (some ⟨2019, 1, 10⟩) ⟨2026, 1, 1⟩
    ja ja nein nein nein ja nein nein nein nein nein = ja := by decide

/-- Wasserkraft: 400 kW befreit, 401 kW bewilligungspflichtig (Ausnahme offen: offen, sonst ja). -/
example : bewilligungspflicht ⟨2025, 1, 1⟩ .wasserkraft 400 nein nein offen = nein := by decide
example : bewilligungspflicht ⟨2025, 1, 1⟩ .wasserkraft 401 nein nein nein = ja := by decide
example : bewilligungspflicht ⟨2025, 1, 1⟩ .wasserkraft 401 nein nein offen = offen := by decide

/-- Sonstige Anlagen: 5 kW befreit, 6 kW nicht. -/
example : bewilligungspflicht ⟨2025, 1, 1⟩ .sonstige 5 nein nein nein = nein := by decide
example : bewilligungspflicht ⟨2025, 1, 1⟩ .sonstige 6 nein nein nein = ja := by decide

/-- Photovoltaik: bis 1000 kW befreit, 1001 kW bewilligungspflichtig; eine Anlage über 1000 kW auf einer künstlichen Struktur ist befreit. -/
example : bewilligungspflicht ⟨2025, 1, 1⟩ .photovoltaik 1000 nein nein nein = nein := by decide
example : bewilligungspflicht ⟨2025, 1, 1⟩ .photovoltaik 1001 nein nein nein = ja := by decide
example : bewilligungspflicht ⟨2025, 1, 1⟩ .photovoltaik 1001 nein ja nein = nein := by decide

/-- Ab 2027 sind Wasserkraft und Photovoltaik immer `offen`, auch wenn `erneuerbar` falsch mit `nein` angegeben ist. -/
example : bewilligungspflicht ⟨2027, 1, 1⟩ .photovoltaik 1001 nein nein nein = offen := by decide
example : bewilligungspflicht ⟨2027, 1, 1⟩ .reserve 401 nein nein nein = ja := by decide

/-- Vor dem 22. November 2024 gibt es kein Ergebnis. -/
example : bewilligungspflicht ⟨2024, 11, 21⟩ .sonstige 6 nein nein nein = offen := by decide
example : bewilligungspflicht ⟨2024, 11, 22⟩ .sonstige 6 nein nein nein = ja := by decide

/-- Erlöschen Z 1: Rechtskraft am Mittwoch 10. Jänner 2024, Fertigstellung nicht angezeigt; das Fünfjahresende ist Mittwoch 10. Jänner 2029. -/
example : erloeschenZ1 ⟨2024, 1, 10⟩ ⟨2029, 1, 10⟩ nein nein nein = nein := by decide
example : erloeschenZ1 ⟨2024, 1, 10⟩ ⟨2029, 1, 11⟩ nein nein nein = ja := by decide
example : erloeschenZ1 ⟨2024, 1, 10⟩ ⟨2029, 1, 11⟩ nein ja nein = nein := by decide
example : erloeschenZ1 ⟨2024, 1, 10⟩ ⟨2029, 1, 11⟩ nein nein ja = offen := by decide

/-- Erlöschen Z 2: Fertigstellung am 1. März 2026, Betrieb nicht aufgenommen: nach einem Jahr (1. März 2027) erloschen. -/
example : erloeschenZ2 ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ nein nein nein = nein := by decide
example : erloeschenZ2 ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ nein nein nein = ja := by decide

/-- War die Frist der Z 1 vor dem 23. Juni 2018 um, steht ein Erlöschen nicht fest; endet sie an diesem Tag oder später, schon. -/
example : erloeschenZ1 ⟨2013, 6, 21⟩ ⟨2026, 1, 2⟩ nein nein nein = offen ∧
    erloeschenZ1 ⟨2013, 6, 24⟩ ⟨2026, 1, 2⟩ nein nein nein = ja := by decide +kernel

/-- Ganzes Erlöschen: die Einstellung (Z 5) genügt allein. -/
example : erloschen ⟨2020, 5, 20⟩ (some ⟨2020, 5, 20⟩) (some ⟨2020, 5, 20⟩) ⟨2026, 1, 1⟩
    ja ja ja nein nein nein nein nein nein nein nein = nein := by decide
example : erloschen ⟨2020, 5, 20⟩ (some ⟨2020, 5, 20⟩) (some ⟨2020, 5, 20⟩) ⟨2026, 1, 1⟩
    ja ja ja nein ja nein nein nein nein nein nein = ja := by decide

/-- Bis zur Größengrenze der jeweiligen Art ist keine Bewilligung nötig, auch wenn die Ausnahmen offen sind. -/
theorem ooe_bewilligung_frei (art : Art) (kw : Nat) (h : kw ≤ schwelleKW art) (erneuerbar aufStruktur ausnahme : Wertung) :
    bewilligungspflicht ⟨2025, 1, 1⟩ art kw erneuerbar aufStruktur ausnahme = nein := by
  have h1 : Datum.le fassungAb6 ⟨2025, 1, 1⟩ = true := by decide
  have h2 : Datum.le eabgAb ⟨2025, 1, 1⟩ = false := by decide
  simp [bewilligungspflicht, h1, h2, befreitNachGroesse, h]

/-- Bis zum rechnerischen Ende der Fünfjahresfrist der Z 1 erlischt nach dieser Regel nichts. -/
theorem ooe_erloeschen_frist (rechtskraft stichtag : Datum) (anhaengig entschieden : Wertung)
    (h : Datum.le stichtag (rechtskraft.plusJahre 5) = true) :
    erloeschenZ1 rechtskraft stichtag nein anhaengig entschieden ≠ ja := by
  unfold erloeschenZ1 nurAb
  rw [erloschen_nicht_vor_fristende _ _ _ _ _ h]
  split <;> (try split) <;> simp

end AustrianLawLean.OoeElWOG
