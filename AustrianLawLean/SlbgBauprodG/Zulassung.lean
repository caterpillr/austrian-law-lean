import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Bauproduktegesetz: Dauer der Bautechnischen Zulassung (§ 8 Abs 4)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20000919` (RIS, Landesrecht Salzburg). Fassung: `LSB40016503`, in Kraft seit 1. 1. 2015 (§ 20 Abs 1); in der
RIS-Liste der Gesamtfassung vom 2027-01-01 gibt es für § 8 keine spätere Fassung.

Wortlaut § 8 Abs 4 (Auszug, Fassung `LSB40016503`; Sätze nach Zählung des Absatzes):
* Satz 1: „Über den Antrag auf Erteilung einer Bautechnischen Zulassung ist mit Bescheid zu entscheiden.“
* Satz 4: „Die Bautechnische Zulassung ist auf höchstens fünf Jahre zu befristen.“
* Satz 5: „Eine Verlängerung um jeweils höchstens fünf Jahre ist zulässig, wenn der Antrag vor Ablauf der Frist eingebracht worden ist.“

Annahmen (Lesarten):
* Zählweise: fünf Kalenderjahre ab dem Tag des Beginns. Der letzte Tag, den die Befristung höchstens haben darf, ist der Tag vor
  dem gleichen Datum nach fünf Jahren. Der Text nennt keine Zählweise. Fällt das Ende auf den Tag danach, ist das Ergebnis `offen`
  (die Frist könnte auch mit diesem Tag enden). Für einen Beginn am 29. Februar fehlt das gleiche Datum in den Folgejahren:
  `offen`.
* „vor Ablauf der Frist“: ein Antrag am letzten Tag der Frist zählt noch als rechtzeitig. Ein Antrag danach ist verspätet,
  wenn der letzte Tag auf einen Werktag fällt; fällt er auf Samstag oder Sonntag, ist das Ergebnis `offen`, weil eine
  Verschiebung des Fristendes nicht geregelt ist (siehe Nicht modelliert).
* Die Verlängerung beginnt am Tag nach dem Ablauf der bisherigen Frist (Lesart, der Text sagt nur „um jeweils höchstens fünf
  Jahre“).
* Eingaben, bei denen das Ende vor dem Stichtag liegt, sind unmöglich: `offen`.

## Rechtsprechung

Abfragen im RIS am 1. 1. 2027: Norm „Bauproduktegesetz“ mit Suchworten „Bautechnische Zulassung“ bei VwGH, LVwG und
Justiz: je 0 Treffer in den Rechtssätzen. Ein Rechtssatz zur Dauer der Befristung oder zur Verlängerung liegt nicht vor; die
Regeln oben folgen allein dem Wortlaut (und sind deshalb keine Rechtsprechungssätze).

## Befunde

* Eine Befristung über fünf Jahre hinaus ist nicht zulässig (`befristung_sieben_jahre_nein`). Die Grenze liegt beim Tag vor dem
  gleichen Datum nach fünf Jahren, das ist eine Zählweise (Annahme); einen Tag danach ist es `offen` (`befristung_grenze_beispiel`).
* Eine Verlängerung braucht den Antrag vor dem Ablauf; ein Antrag danach ist verspätet, außer der Ablauf fällt auf ein Wochenende
  (`verlaengerung_verspaetet_nein`, `verlaengerung_wochenende_offen`).

## Geltungsbeginn

Modelliert ist § 8 in der Fassung `LSB40016503`, in Kraft seit 1. 1. 2015 (§ 20 Abs 1). Für einen Stichtag vor diesem Tag
(Erteilung vor 2015) ist das Ergebnis `offen`. Für Zulassungen vor 2015 sagt § 20 nur, dass Österreichische Technische
Zulassungen und Übereinstimmungszeugnisse bis zum Ablauf ihrer Geltungsdauer gültig bleiben (§ 20 Abs 4); ob und wie lange eine
frühere Bautechnische Zulassung gilt, ist hier nicht geprüft.

## Nicht modelliert

* Die Voraussetzungen der Erteilung (§ 8 Abs 1 bis 3 und Abs 4 Sätze 1 und 2), die Vorschreibungen (§ 8 Abs 4 Satz 3), Inhalt
  (Abs 5), Wirkung gegenüber Dritten (Abs 6) und die jährliche Liste (Abs 7).
* Feiertage: ein Ablauf auf einen Feiertag, der kein Samstag und Sonntag ist, wird hier wie ein Werktag behandelt; eine
  Verschiebung des Fristendes (§ 33 AVG, § 903 ABGB) ist nicht geprüft. Das ist eine offene Stelle.
* Die Zustellung oder das Einlangen des Antrags (Postaufgabe oder Einlangen) ist nicht geregelt: `antrag` ist der Tag, den der
  Aufrufer angibt.
* Eine Zulassung aus einem anderen Bundesland nach der Länder-Vereinbarung gilt als gleichwertig (§ 8 Abs 7 Satz 2); dieses Modul
  gilt nur für Zulassungen dieses Gesetzes.
-/

namespace AustrianLawLean.SlbgBauprodG.Zulassung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Datum

/-- Höchstdauer einer Befristung (Satz 4) und jeder Verlängerung (Satz 5) in Jahren. -/
def hoechstdauerJahre : Nat := 5

/-- Beginn der Fassung von § 8 (§ 20 Abs 1: in Kraft seit 1. 1. 2015). -/
def fassungBeginn : AustrianLawLean.Grundlagen.Datum := ⟨2015, 1, 1⟩

/-- Der letzte Tag, den eine Befristung ab dem Stichtag `stichtag` (Tag der Erteilung) höchstens haben darf
    (Zählweise als Annahme: siehe Dateikopf). -/
def hoechstesEnde (stichtag : AustrianLawLean.Grundlagen.Datum) : AustrianLawLean.Grundlagen.Datum :=
  vortag (plusJahre stichtag hoechstdauerJahre)

/-- Befristung auf das Ende `ende` bei Erteilung am `stichtag`: `ja`, wenn das Ende nicht nach dem Höchstende liegt; `offen`
    bei einem Tag danach (Zählweise), vor dem 1. 1. 2015, bei einem Stichtag am 29. Februar und bei einem Ende vor dem
    Stichtag (unmögliche Eingabe); sonst `nein`. -/
def befristungZulaessig (stichtag ende : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if stichtag.lt fassungBeginn = true then .offen
  else if ende.lt stichtag = true then .offen
  else if stichtag.monat = 2 ∧ stichtag.tag = 29 then .offen
  else if le ende (hoechstesEnde stichtag) then .ja
  else if le ende (folgetag (hoechstesEnde stichtag)) then .offen
  else .nein

/-- Verlängerung: der Antrag (`antrag`) wird vor dem Ablauf der bisherigen Frist (letzter Tag `ablauf`) eingebracht.
    `ja`, wenn er am Ablauf oder früher liegt. Nach dem Ablauf: `offen`, wenn der Ablauf auf Samstag oder Sonntag fällt
    (Verschiebung ungeregelt), sonst `nein`. -/
def verlaengerungAntragRechtzeitig (ablauf antrag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if le antrag ablauf then .ja
  else if 5 ≤ wochentag ablauf then .offen
  else .nein

/-- Eine Verlängerung nach Ablauf `ablauf`, rechtzeitig beantragt (`antrag`), bis zum Ende `neuesEnde`: die
    Verlängerung beginnt am Tag nach dem Ablauf (Lesart) und darf höchstens fünf Jahre dauern. -/
def verlaengerungZulaessig (ablauf antrag neuesEnde : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  match verlaengerungAntragRechtzeitig ablauf antrag with
  | .ja => befristungZulaessig (folgetag ablauf) neuesEnde
  | .nein => .nein
  | .offen => .offen

/-! ## Sätze und Beispiele -/

/-- Beispiel: Beginnt die Zulassung am 1. 1. 2027, ist das Höchstende der 31. 12. 2031. -/
theorem hoechstesEnde_beispiel : hoechstesEnde ⟨2027, 1, 1⟩ = ⟨2031, 12, 31⟩ := by
  decide

/-- Beispiel: Eine Zulassung vom 1. 1. 2027 bis 31. 12. 2031 ist zulässig; bis 1. 1. 2032 ist es ungeklärt (Zählweise), nicht
    „nein“. -/
theorem befristung_grenze_beispiel :
    befristungZulaessig ⟨2027, 1, 1⟩ ⟨2031, 12, 31⟩ = .ja ∧ befristungZulaessig ⟨2027, 1, 1⟩ ⟨2032, 1, 1⟩ = .offen := by
  decide

/-- Beispiel: Eine Befristung auf sieben Jahre ist nicht zulässig (auch mit dem Tag danach nicht, nach der Zählweise). -/
theorem befristung_sieben_jahre_nein :
    befristungZulaessig ⟨2027, 1, 1⟩ ⟨2033, 12, 31⟩ = .nein := by
  decide

/-- Beispiel: Ein Beginn am 29. Februar ist `offen`: die Zählweise für den Jahrestag ist nicht geregelt. -/
theorem befristung_schaltjahr_offen : befristungZulaessig ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = .offen := by
  decide

/-- Beispiel: Eine Erteilung vor dem 1. 1. 2015 ist `offen`, auch wenn die Dauer über fünf Jahre nicht hinausginge. -/
theorem befristung_vor_2015_offen : befristungZulaessig ⟨2014, 6, 1⟩ ⟨2019, 5, 31⟩ = .offen := by
  decide

/-- Beispiel: Ein Ende vor dem Stichtag ist eine unmögliche Eingabe und gibt `offen`, nicht `ja`. -/
theorem befristung_ende_vor_stichtag_offen : befristungZulaessig ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ = .offen := by
  decide

/-- Beispiel: Ein Antrag am Ablauf (31. 12. 2031, ein Mittwoch) ist rechtzeitig, einer am 1. 1. 2032 nicht. -/
theorem verlaengerung_antrag_grenze :
    verlaengerungAntragRechtzeitig ⟨2031, 12, 31⟩ ⟨2031, 12, 31⟩ = .ja ∧
    verlaengerungAntragRechtzeitig ⟨2031, 12, 31⟩ ⟨2032, 1, 1⟩ = .nein := by
  decide

/-- Beispiel: Fällt der Ablauf auf einen Samstag (31. 12. 2033), ist ein Antrag am 2. 1. 2034 `offen`, nicht `nein`. -/
theorem verlaengerung_wochenende_offen : verlaengerungAntragRechtzeitig ⟨2033, 12, 31⟩ ⟨2034, 1, 2⟩ = .offen := by
  decide

/-- Beispiel: Eine rechtzeitig beantragte Verlängerung ab dem 1. 1. 2032 bis 31. 12. 2036 ist zulässig; bis 31. 12. 2037 nicht. -/
theorem verlaengerung_fuenf_jahre :
    verlaengerungZulaessig ⟨2031, 12, 31⟩ ⟨2031, 12, 1⟩ ⟨2036, 12, 31⟩ = .ja ∧
    verlaengerungZulaessig ⟨2031, 12, 31⟩ ⟨2031, 12, 1⟩ ⟨2037, 12, 31⟩ = .nein := by
  decide

/-- Beispiel: Eine verspätete Verlängerung ist nicht zulässig, auch wenn die neue Dauer fünf Jahre nicht übersteigt. -/
theorem verlaengerung_verspaetet_nein :
    verlaengerungZulaessig ⟨2031, 12, 31⟩ ⟨2032, 1, 2⟩ ⟨2036, 12, 31⟩ = .nein := by
  decide

end AustrianLawLean.SlbgBauprodG.Zulassung
