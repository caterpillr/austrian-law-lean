import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LehrerDiensthoheit.Sperren

/-!
# Steiermärkisches Landeslehrer-Diensthoheitsgesetz 1966: Leistungsfeststellungs- und Disziplinarkommissionen (Bestellung, Ruhen, Beschluss)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Steiermärkisches Landeslehrer-Diensthoheitsgesetz 1966 (Gesetzesnummer 20000110), geltende Fassung am 30. Dezember 2026 (Text aus
dem Zwischenspeicher des Projekts, Sammelabruf der Gruppe, 30. Dezember 2026). Dokumentnummern der modellierten Paragraphen (geltende
Fassung): § 12 `LST40028708` (seit 6. 1. 2022), § 14 `LST40017079` (seit 1. 8. 2014), § 18 `LST40028712` (seit 6. 1. 2022), § 22 `LST40013398`
(seit 1. 1. 2014).

## Geltungsbeginn

* **§ 12 und § 18** gelten in der Fassung seit 6. Jänner 2022. Vor diesem Tag gibt die Strafsperre und die Sechswochenfrist `offen` aus; die Fassung von
  2019 bis 2021 ist nicht abgeglichen. Die Dauer und das Ruhen (ohne Datum) gelten unabhängig davon.
* **§ 14** gilt in der Fassung seit 1. August 2014; die Fassung 2010 bis 2013 ist nicht abgeglichen. Die Funktionen ohne Datum gelten nur für
  Verfahren nach diesem Tag.
* **§ 22** gilt in der Fassung seit 1. Jänner 2014 (Novelle LGBl. Nr. 87/2013, § 27 Abs 6); dasselbe gilt.
* **§ 26 Abs 3 (Übergang von 1966):** Die damals zu bildenden Kommissionen sind nicht mehr Gegenstand; das Modell rechnet nicht mit einer Übergangsbestimmung.

## Zitate

* **§ 12 Abs 1:** „Die Mitglieder der Leistungsfeststellungskommission werden von der Landesregierung mit Wirkung vom 1. Jänner eines
  Kalenderjahres auf die Dauer von fünf Jahren bestellt.“
* **§ 12 Abs 3:** „… innerhalb von drei Jahren nach der rechtskräftigen Verhängung einer Disziplinarstrafe nicht bestellt werden.“
* **§ 12 Abs 9:** „Wird der Vorschlag gemäß Abs. 8 nach den rechtskräftig abgeschlossenen Personalvertretungswahlen trotz Aufforderung innerhalb
  von sechs Wochen nicht oder im Sinn des Abs. 3 nicht rechtmäßig erstattet, so ist die Bestellung der Vertreterinnen/Vertreter (Ersatzmitglieder) der
  Landeslehrerinnen/Landeslehrer ohne Vorschlag vorzunehmen.“
* **§ 14 Abs 1:** „Die Leistungsfeststellungskommissionen sind bei Anwesenheit der/des Vorsitzenden und von mindestens zwei Mitgliedern beschlussfähig.“
* **§ 14 Abs 2:** „Die Leistungsfeststellungskommissionen fassen ihre Beschlüsse mit einfacher Stimmenmehrheit. Eine Stimmenenthaltung ist unzulässig.“
* **§ 14 Abs 3:** „… Bei Stimmengleichheit entscheidet die Stimme der/des Vorsitzenden.“
* **§ 18 Abs 1:** „Die Mitglieder der Disziplinarkommissionen werden von der Landesregierung mit Wirkung vom 1. Jänner eines Kalenderjahres auf die
  Dauer von vier Jahren bestellt.“
* **§ 18 Abs 4:** Ruhen in den Fällen des § 18 Abs 4, im Wortlaut wie § 12 Abs 4 mit der Disziplinarkommission als Gremium (Einleitung eines
  Disziplinarverfahrens wegen einer Dienstpflichtverletzung bis zu dessen rechtskräftigem Abschluss, Suspendierung, Außerdienststellung, Urlaub von
  mehr als drei Monaten, Präsenz- oder Zivildienst).
* **§ 22 Abs 1:** „Beschlussfähig sind die Disziplinarkommissionen, wenn die/der Vorsitzende und drei Mitglieder anwesend sind.“
* **§ 22 Abs 2:** „Die Disziplinarkommission fasst ihre Beschlüsse mit einfacher Stimmenmehrheit …“ (Verweis auf § 91 Abs 1 des Landeslehrer-Dienstrechtsgesetzes 1984).
* **§ 22 Abs 3:** „Die Disziplinarstrafe der Entlassung darf nur einstimmig verhängt werden …“ (Verweis wie in Abs 2).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 30. 12. 2026 (durch den Leser, Ergebnisse in `fleet/state/work/lehrer-diensthoheit-rest/RIS-WEB.md`): zum Titel 56 Vwgh-,
4 Lvwg- und 21 Vfgh-Treffer. Gelesen wurden nur Texte, die die modellierten Paragraphen nicht betreffen. Keine Rechtssätze zu den Vorschriften
dieses Moduls gefunden; die übrigen Treffer sind nicht gelesen. Die Auslegung beruht auf dem Wortlaut.
Zur Disziplinarkommission (Stichwort „Disziplinarkommission“, Vwgh 2 Treffer, Lvwg 241): nur ein Vwgh-Erkenntnis von 2005 (Oö) gelesen, es nennt keine Beschlussregel.

## Die Lesarten

* **Lesart Kalenderjahre (§ 12 Abs 1, § 18 Abs 1):** Die Bestellung wirkt vom 1. Jänner `j`; die Dauer von fünf bzw. vier Jahren endet mit dem
  31. Dezember `j + 4` bzw. `j + 3`. Der erste Tag danach ist der 1. Jänner `j + 5` bzw. `j + 4`.
* **Lesart Vorschlag nach der Aufforderung (§ 12 Abs 9):** Die Sechswochenfrist läuft ab der Aufforderung, nicht ab der Wahl. Am letzten Tag der
  Frist gilt sie als noch nicht verstrichen (`offen`).
* **Lesart Beschlussfähigkeit ohne Umkehrung (§ 14 Abs 1, § 22 Abs 1):** Die Sätze nennen die Anwesenheit als Voraussetzung der
  Beschlussfähigkeit. Ist die Anwesenheit nach dem Text vollständig, gilt die Kommission als beschlussfähig (`ja`); fehlt eine Person, sagt der
  Satz nichts Weiteres: `offen`.
* **Lesart Gleichstand in der Disziplinarkommission (§ 22 Abs 2):** Der Satz verweist auf § 91 Abs 1 LDG 1984, dessen Text nicht gelesen ist. Bei
  Gleichstand sagt dieses Gesetz nichts: `offen`.

## Befunde

* **Leistungsfeststellung: Vorsitz entscheidet den Gleichstand.** `lfBeschluss` gibt bei gleicher Zahl das Votum des Vorsitzenden aus
  (`lfGleichstandVorsitz`): Der Vorsitz zählt in den Stimmen mit, daher ist der Gleichstand entschieden.
* **Disziplinarkommission: Gleichstand offen.** `dkBeschluss` gibt bei Gleichstand `offen`, weil die Regel in § 91 LDG 1984 liegt, nicht im Modell.
* **Entlassung nur einstimmig.** Eine Gegenstimme schließt die Entlassung aus (`Sperren.einstimmigEntlassung`); ohne Gegenstimme bleibt es `offen`.
* **Dreijahressperre nach der Strafe.** Eine Bestellung in den drei Jahren nach der Strafe ist `nein`; danach `offen` (`strafSperreStmk`).
* **Stimmenthaltung ist unzulässig.** Das Modell hat für die Stimmenthaltung keinen Ausgang; die Stimmen sind Ja und Nein.

## Nicht modelliert

* **§ 8 bis § 11 (Leistungsfeststellung der Lehrpersonen, Schulart-Kommissionen, Religionslehrer):** Zuständigkeiten und Vorschlagsrechte; nur das
  Fristen-Ergebnis des § 12 Abs 9 ist gerechnet.
* **§ 12 Abs 5a und § 18 Abs 5a (Abberufung aus wichtigem Grund):** Wertung der Pflichtverletzung, bleibt bei der Landesregierung.
* **§ 12 Abs 5 und § 18 Abs 5 (Ende der Mitgliedschaft):** Tatsachen ohne Modell; das Modell rechnet das Ende nicht. Eine Mitgliedschaft, die ruht oder endet, hindert nach § 12 Abs 3 Satz 2 bzw. § 18 Abs 3 Satz 2 auch die Bestellung (nicht modelliert).
* **§ 12 Abs 6 und § 18 Abs 6 (Ersatz aus anderen Dienststellen), § 13 und § 19 (Reihenfolge der Ersatzmitglieder):** Verwaltungsregeln ohne
  Rechtsfolge im Modell.
* **§ 20 und § 21 (Disziplinaranwältin oder -anwalt, Religionslehrer):** nicht gerechnet.
* **§ 22 Abs 4 und § 14 Abs 4 (Weisungsfreiheit und Aufsicht):** keine Rechtsfolge im Modell.
* **§ 12 Abs 11 und § 18 Abs 11 (Fortführung nach Ablauf der Funktionsdauer):** nicht gerechnet; die Kommission bleibt bis zur Neubestellung im Amt.
-/

namespace AustrianLawLean.StmkLDHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Fassung von § 12 und § 18 (seit 6. Jänner 2022; Dokumentnummern `LST40028708`, `LST40028712`). -/
def geltungsbeginn2022 : Datum := ⟨2022, 1, 6⟩

/-- Erster Tag nach der fünfjährigen Bestellungsdauer der Leistungsfeststellungskommission (§ 12 Abs 1), bestellt zum 1. Jänner `j`. -/
def ersterTagNachLf (j : Nat) : Datum := ⟨j + 5, 1, 1⟩

/-- Erster Tag nach der vierjährigen Bestellungsdauer der Disziplinarkommission (§ 18 Abs 1), bestellt zum 1. Jänner `j`. -/
def ersterTagNachDk (j : Nat) : Datum := ⟨j + 4, 1, 1⟩

/-- Ausgewiesen: Eine Bestellung zum 1. Jänner 2022 läuft bis zum 31. Dezember 2026; der erste Tag danach ist der 1. Jänner 2027. -/
example : ersterTagNachLf 2022 = ⟨2027, 1, 1⟩ := rfl

/-- Ausgewiesen: Die Disziplinarkommission, bestellt zum 1. Jänner 2022, ist ab dem 1. Jänner 2026 neu zu bestellen. -/
example : ersterTagNachDk 2022 = ⟨2026, 1, 1⟩ := rfl

/-- Strafsperre (§ 12 Abs 3 Leistungsfeststellung, § 18 Abs 3 Disziplinarkommission; Fassung seit 6. 1. 2022): vor diesem Tag `offen`,
    sonst die gemeinsame Sperre aus `Sperren`. -/
def strafSperreStmk (strafe am : Datum) : Wertung :=
  AustrianLawLean.LehrerDiensthoheit.Sperren.strafSperreWertung geltungsbeginn2022 strafe am

/-- Ausgewiesen: Strafe am 1. Februar 2024, Bestellung am 1. Februar 2025 ist gesperrt. -/
example : strafSperreStmk ⟨2024, 2, 1⟩ ⟨2025, 2, 1⟩ = .nein := by decide

/-- Ausgewiesen: Die Sperre gilt vor dem 6. Jänner 2022 nicht sicher; dort bleibt es bei `offen`. -/
example : strafSperreStmk ⟨2018, 2, 1⟩ ⟨2020, 2, 1⟩ = .offen := by decide

/-- Vorschlag der Lehrervertreter nach Aufforderung (§ 12 Abs 9, Fassung seit 6. 1. 2022): Ist der Vorschlag innerhalb der Frist rechtmäßig erstattet, ist die
    Bestellung nicht ohne Vorschlag (`nein`). Fehlt er, und ist die Sechswochenfrist ab der Aufforderung `aufforderung` am Tag `am` vorbei, ist die
    Bestellung ohne Vorschlag vorzunehmen (`ja`). Am letzten Tag der Frist und vorher `offen`. Vor dem 6. Jänner 2022 `offen`. -/
def ohneVorschlagWertung (aufforderung am : Datum) (rechtzeitigRechtmaessig : Bool) : Wertung :=
  if Datum.lt am geltungsbeginn2022 then .offen
  else if rechtzeitigRechtmaessig then .nein
  else if Datum.le am (Datum.plusTage aufforderung 42) then .offen
  else .ja

/-- Ausgewiesen: Sechs Wochen nach der Aufforderung am 1. März 2025 ist der 12. April 2025 noch offen. -/
example : ohneVorschlagWertung ⟨2025, 3, 1⟩ ⟨2025, 4, 12⟩ false = .offen := by decide

/-- Ausgewiesen: Am 13. April 2025, nach der Sechswochenfrist, ist die Bestellung ohne Vorschlag möglich. -/
example : ohneVorschlagWertung ⟨2025, 3, 1⟩ ⟨2025, 4, 13⟩ false = .ja := by decide

/-- Ausgewiesen: Ein rechtmäßiger Vorschlag schließt die Bestellung ohne Vorschlag aus. -/
example : ohneVorschlagWertung ⟨2025, 3, 1⟩ ⟨2025, 6, 1⟩ true = .nein := by decide

/-- Ruhen (§ 12 Abs 4 Leistungsfeststellung, § 18 Abs 4 Disziplinarkommission): Tatsachen aus dem Dienstverhältnis. Ohne Voreinstellung. -/
structure Ruhefakten where
  /-- Einleitung eines Disziplinarverfahrens wegen einer Dienstpflichtverletzung, bis zum rechtskräftigen Abschluss. -/
  disziplinarverfahrenOffen : Bool
  /-- Suspendierung vom Dienst. -/
  suspendiert : Bool
  /-- Außerdienststellung. -/
  ausserDienststellt : Bool
  /-- Urlaub von mehr als drei Monaten. -/
  urlaubUeberDreiMonate : Bool
  /-- Ordentlicher oder außerordentlicher Präsenzdienst oder Zivildienst. -/
  praesenzOderZivildienst : Bool

/-- Ruht die Mitgliedschaft? Ja, wenn eine der fünf Tatsachen vorliegt. -/
def ruhtFestgestellt (f : Ruhefakten) : Bool :=
  f.disziplinarverfahrenOffen || f.suspendiert || f.ausserDienststellt || f.urlaubUeberDreiMonate || f.praesenzOderZivildienst

/-- Ausgewiesen: Ein Urlaub von vier Monaten lässt die Mitgliedschaft ruhen. -/
example : ruhtFestgestellt ⟨false, false, false, true, false⟩ = true := rfl

/-- Ausgewiesen: Ohne eine der fünf Tatsachen ruht sie nicht. -/
example : ruhtFestgestellt ⟨false, false, false, false, false⟩ = false := rfl

/-- Beschlussfähigkeit der Leistungsfeststellungskommission (§ 14 Abs 1): Vorsitz und mindestens zwei Mitglieder anwesend, dann `ja`
    (Lesart: der Satz nennt die Anwesenheit als hinreichende Voraussetzung); sonst `offen`. Ohne Datum; gilt für die Fassung seit 1. 8. 2014. -/
def lfBeschlussfaehigWertung (vorsitzAnwesend : Bool) (mitglieder : Nat) : Wertung :=
  if vorsitzAnwesend && 2 ≤ mitglieder then .ja else .offen

/-- Ausgewiesen: Vorsitz und zwei Mitglieder genügen. -/
example : lfBeschlussfaehigWertung true 2 = .ja := by decide

/-- Ausgewiesen: Ohne Vorsitz bleibt es `offen`. -/
example : lfBeschlussfaehigWertung false 3 = .offen := by decide

/-- Beschluss der Leistungsfeststellungskommission (§ 14 Abs 2 und 3): einfache Mehrheit. Bei Gleichstand entscheidet die Stimme des
    Vorsitzenden, der mitzählt. Eine Stimmenthaltung gibt es nicht (§ 14 Abs 2 Satz 2). -/
def lfBeschluss (ja nein : Nat) (vorsitzJa : Bool) : Wertung :=
  if ja + nein = 0 then .offen
  else if nein < ja then .ja
  else if ja < nein then .nein
  else if vorsitzJa then .ja else .nein

/-- Ausgewiesen: Drei zu eins ist beschlossen. -/
example : lfBeschluss 3 1 false = .ja := by decide

/-- Satz für zwei zu zwei Stimmen: Die Stimme des Vorsitzenden entscheidet (§ 14 Abs 3). Andere Gleichstände sind nicht gesagt. -/
theorem lfGleichstandVorsitz (vorsitzJa : Bool) : lfBeschluss 2 2 vorsitzJa = if vorsitzJa then .ja else .nein := by
  cases vorsitzJa <;> decide

/-- Ausgewiesen: Bei Gleichstand mit Ja des Vorsitzenden ist beschlossen. -/
example : lfBeschluss 2 2 true = .ja := by decide

/-- Beschluss der Disziplinarkommission (§ 22 Abs 2): einfache Mehrheit; Gleichstand nicht in diesem Gesetz: `offen`. -/
def dkBeschluss (ja nein : Nat) : Wertung :=
  if nein < ja then .ja
  else if ja < nein then .nein
  else .offen

/-- Ausgewiesen: Zwei zu eins ist beschlossen. -/
example : dkBeschluss 2 1 = .ja := by decide

/-- Ausgewiesen: Bei Gleichstand bleibt es `offen`. -/
example : dkBeschluss 2 2 = .offen := by decide

/-- Beschlussfähigkeit der Disziplinarkommission (§ 22 Abs 1): Vorsitz und drei Mitglieder anwesend, dann `ja`; sonst `offen`. -/
def dkBeschlussfaehigWertung (vorsitzAnwesend : Bool) (mitglieder : Nat) : Wertung :=
  if vorsitzAnwesend && 3 ≤ mitglieder then .ja else .offen

/-- Ausgewiesen: Vorsitz und drei Mitglieder genügen. -/
example : dkBeschlussfaehigWertung true 3 = .ja := by decide

/-- Ausgewiesen: Mit nur zwei Mitgliedern bleibt es `offen`. -/
example : dkBeschlussfaehigWertung true 2 = .offen := by decide

end AustrianLawLean.StmkLDHG
