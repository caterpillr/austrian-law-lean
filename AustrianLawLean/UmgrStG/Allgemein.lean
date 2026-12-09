import AustrianLawLean.UmgrStG.Einbringung

/-!
# Ergänzende Vorschriften (2. Hauptstück UmgrStG: §§ 39, 43, 44)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Umgründungssteuergesetz (UmgrStG, BGBl. Nr. 699/1991): § 39 (`NOR12055780`), § 43 (`NOR40254351`), § 44 (`NOR40133319`). Alle drei lauten in der Fassung vom
1. Jänner 2030 gleich; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 39 UmgrStG:** „Werden mehrere Umgründungen, die dasselbe Vermögen ganz oder teilweise betreffen, auf einen Stichtag bezogen, gilt für ertragsteuerliche Zwecke erst die letzte Vermögensübertragung für den oder die
  davon betroffenen Rechtsnachfolger als mit dem Beginn des auf den ersten Umgründungsstichtag folgenden Stichtages bewirkt, wenn dies von sämtlichen an den Umgründungen Beteiligten in einem Umgründungsplan festgelegt
  wird. Voraussetzung ist, daß der Umgründungsplan spätestens am Tag der Beschlußfassung der ersten Umgründung gefaßt und in allen Umgründungsverträgen auf diesen Plan Bezug genommen wird.“
* **§ 43 Abs 1 Satz 1 und 3 UmgrStG:** „Wer Vermögen durch eine Umgründung überträgt oder übernimmt, hat die Umgründung abweichend von der Frist des § 121 der Bundesabgabenordnung innerhalb der im ersten Hauptstück
  genannten Frist dem für die Erhebung der Einkommen- oder Körperschaftsteuer zuständigen Finanzamt unter Verwendung des dafür vorgesehenen amtlichen Formulars elektronisch über FinanzOnline anzuzeigen. […] Abweichend
  vom ersten Satz kann von einer Anzeige in elektronischer Form abgesehen werden, wenn der übertragende oder der übernehmende Rechtsträger im Zeitpunkt des Beschlusses oder der vertraglichen Unterfertigung der Umgründung
  nicht über eine inländische Steuernummer verfügt.“
* **§ 44 UmgrStG:** „Die Anwendung der Bestimmungen dieses Bundesgesetzes ist zu versagen, wenn die Umgründungsmaßnahmen der Umgehung oder Minderung einer Abgabenpflicht im Sinne des § 22 der Bundesabgabenordnung dienen
  oder wenn die Umgründungsmaßnahmen als hauptsächlichen Beweggrund oder als einen der hauptsächlichen Beweggründe die Steuerhinterziehung oder –umgehung im Sinne des Artikels 15 der Richtlinie Nr. 2009/133/EG […] haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UmgrStG §44"` und `"UmgrStG §39"` (Vwgh, Volltext). Zu § 39 gibt es einen Treffer (VwGH 99/16/0119), der Kapitalverkehrsteuern betrifft und hier nicht verwendet wird.

* **VwGH Ro 2024/13/0020 (ECLI:AT:VWGH:2026:RO2024130020.J05):** „Missbräuchlichen Gestaltungen kann daher auf Grundlage des § 22 BAO auch dann entgegengetreten werden, wenn die Einbringung nicht dem UmgrStG unterliegt.“
* **VwGH 2002/14/0074 (ECLI:AT:VWGH:2004:2002140074.X01):** „Nach ständiger Rechtsprechung des VwGH wird als Missbrauch im Sinn des § 22 BAO eine rechtliche Gestaltung angesehen, die im Hinblick auf die wirtschaftliche Zielsetzung
  ungewöhnlich und unangemessen ist und nur aufgrund der damit verbundenen Steuerersparnis verständlich wird.“ Ob eine Gestaltung so zu beurteilen ist, ist im Modell die Eingabe `umgehungBao22`.

## Befunde

* **Umgründungsplan nur vor dem ersten Beschluss (`plan_nur_rechtzeitig`):** Der Plan wirkt nur, wenn alle Beteiligten ihn beschließen, er spätestens am Tag der ersten Beschlussfassung gefasst ist und alle Verträge auf ihn verweisen.
  Ein Plan am Tag danach wirkt nicht.
* **Anzeige binnen der Umgründungsfrist (`anzeige_ergebnis_fristende`):** Die Anzeige über FinanzOnline wahrt die Frist am Tag des Fristendes, nicht am Tag danach; ohne inländische Steuernummer kann nur von der *elektronischen* Form abgesehen werden
  (§ 43 Abs 1 Satz 3: „von einer Anzeige in elektronischer Form abgesehen“); dass die Anzeige dann überhaupt entfällt, sagt das Gesetz nicht (und die Meldung nach § 13 bleibt, Satz 2).
* **Missbrauch versagt die Anwendung ganz (`missbrauch_versagt_alles`):** Dient die Umgründung der Umgehung oder Minderung einer Abgabenpflicht (§ 22 BAO), ist das Gesetz nicht anzuwenden; es folgt die Besteuerung wie bei
  einem Tausch oder einer Veräußerung (nicht modelliert).

**Annahmen:** „innerhalb der im ersten Hauptstück genannten Frist“ (§ 43 Abs 1) wird als die Neun-Monats-Frist des § 13 Abs 1 verstanden (Lesart; bei Verschmelzung und Umwandlung kommt es auf die Anmeldung zum Firmenbuch an,
§ 220 Abs 3 AktG, siehe `AustrianLawLean.UmgrStG.Gesellschaftsrecht`); das Fristende wird nach § 108 BAO berechnet. Ob eine Gestaltung missbräuchlich ist, ist eine Eingabe.

## Nicht modelliert

* Die Prüfung des Missbrauchs im Einzelfall (§ 22 BAO, Art 15 Fusionsrichtlinie), die Rechtsfolgen der Versagung, die Aufzeichnungspflicht über Buchwerte (§ 43 Abs 2), die Rechtsgrundlage der Umgründungen (§ 40),
  lohnsteuerliche Verhältnisse (§ 41), die Vertragsübernahme (§ 42).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UmgrStG.Allgemein

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum

/-! ## Umgründungsplan (§ 39) -/

/-- Warum ein Umgründungsplan nicht wirkt. -/
inductive PlanGrund where
  /-- Nicht alle an den Umgründungen Beteiligten haben den Plan festgelegt. -/
  | nichtAlleBeteiligten
  /-- Der Plan ist nach dem Tag der Beschlussfassung der ersten Umgründung gefasst. -/
  | zuSpaet
  /-- Nicht in allen Umgründungsverträgen wird auf den Plan Bezug genommen. -/
  | bezugFehlt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung eines Umgründungsplans. -/
inductive PlanErgebnis where
  /-- Der Plan wirkt: Erst die letzte Vermögensübertragung gilt für die Rechtsnachfolger als mit Beginn des auf den ersten Stichtag folgenden Tages bewirkt. -/
  | wirksam
  /-- Der Plan wirkt nicht. -/
  | unwirksam (grund : PlanGrund)
  deriving DecidableEq, Repr

/-- § 39: Die Voraussetzungen des Umgründungsplans. `planTag`: Tag der Fassung des Plans; `ersterBeschluss`: Tag der Beschlussfassung der ersten Umgründung. -/
def pruefePlan (alleBeteiligten : Bool) (planTag ersterBeschluss : Datum) (bezugInAllenVertraegen : Bool) : PlanErgebnis :=
  if alleBeteiligten = false then .unwirksam .nichtAlleBeteiligten
  else if ersterBeschluss.toTag < planTag.toTag then .unwirksam .zuSpaet
  else if bezugInAllenVertraegen = false then .unwirksam .bezugFehlt
  else .wirksam

/-- Befund (§ 39): Ein wirksamer Plan hat alle Voraussetzungen: alle Beteiligten, rechtzeitig, Bezug in allen Verträgen. -/
theorem plan_nur_rechtzeitig (a : Bool) (p e : Datum) (b : Bool) (h : pruefePlan a p e b = .wirksam) :
    a = true ∧ p.toTag ≤ e.toTag ∧ b = true := by
  unfold pruefePlan at h
  by_cases h1 : a = true <;> by_cases h2 : e.toTag < p.toTag <;> by_cases h3 : b = true <;> simp_all <;> omega

/-- Beispiel: Alle Ausgänge: Plan am 10. Mai 2026, erster Beschluss am 10. Mai 2026 wirksam, einen Tag später nicht (zu spät); ohne Bezug oder ohne alle Beteiligten ebenfalls nicht. -/
theorem beispiel_plan :
    pruefePlan true ⟨2026, 5, 10⟩ ⟨2026, 5, 10⟩ true = .wirksam ∧
    pruefePlan true ⟨2026, 5, 11⟩ ⟨2026, 5, 10⟩ true = .unwirksam .zuSpaet ∧
    pruefePlan true ⟨2026, 5, 9⟩ ⟨2026, 5, 10⟩ false = .unwirksam .bezugFehlt ∧
    pruefePlan false ⟨2026, 5, 9⟩ ⟨2026, 5, 10⟩ true = .unwirksam .nichtAlleBeteiligten := by
  decide

/-! ## Anzeige (§ 43 Abs 1) -/

/-- Ergebnis der Anzeigepflicht. -/
inductive Anzeige where
  /-- Die elektronische Anzeige über FinanzOnline ist rechtzeitig. -/
  | rechtzeitig
  /-- Die Anzeige ist nach dem Ende der Frist erfolgt. -/
  | verspaetet
  /-- Keine inländische Steuernummer: Von der Anzeige in elektronischer Form kann abgesehen werden (§ 43 Abs 1 Satz 3); ob und wie dann anders anzuzeigen ist, regelt die Bestimmung nicht, und die Frist wird hier nicht geprüft. -/
  | elektronischEntfaelltOhneSteuernummer
  deriving DecidableEq, Repr

/-- § 43 Abs 1: Die Anzeige binnen der Umgründungsfrist; `fristEnde`: das Ende der Frist (§ 108 BAO); `hatSteuernummer`: Übertragender oder Übernehmender hat im Zeitpunkt des Beschlusses oder der Unterfertigung eine inländische Steuernummer. -/
def anzeigeErgebnis (fristEnde : AVG.Fristen.Tag) (anzeige : Datum) (hatSteuernummer : Bool) : Anzeige :=
  if hatSteuernummer = false then .elektronischEntfaelltOhneSteuernummer
  else if anzeige.toTag ≤ fristEnde then .rechtzeitig
  else .verspaetet

/-- Befund (§ 43 Abs 1): Bei Stichtag 31. Dezember 2025 endet die Frist am 30. September 2026; die Anzeige an diesem Tag ist rechtzeitig, einen Tag später verspätet; ohne Steuernummer entfällt nur die elektronische Anzeige. -/
theorem anzeige_ergebnis_fristende :
    anzeigeErgebnis (Einbringung.fristEnde AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩) ⟨2026, 9, 30⟩ true = .rechtzeitig ∧
    anzeigeErgebnis (Einbringung.fristEnde AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩) ⟨2026, 10, 1⟩ true = .verspaetet ∧
    anzeigeErgebnis (Einbringung.fristEnde AVG.Fristen.kalender2026 ⟨2025, 12, 31⟩) ⟨2026, 10, 1⟩ false = .elektronischEntfaelltOhneSteuernummer := by
  decide

/-! ## Missbrauch (§ 44) -/

/-- Anwendung des Gesetzes. -/
inductive Anwendung where
  /-- Das UmgrStG ist anzuwenden. -/
  | angewendet
  /-- Die Anwendung ist zu versagen (§ 44). -/
  | versagt
  deriving DecidableEq, Repr

/-- § 44: Die Anwendung ist zu versagen, wenn die Maßnahmen der Umgehung oder Minderung einer Abgabenpflicht im Sinn des § 22 BAO dienen oder wenn die Steuerhinterziehung oder -umgehung (Art 15 Fusionsrichtlinie)
    einer der hauptsächlichen Beweggründe ist. -/
def missbrauch (umgehungBao22 hauptbeweggrundSteuerumgehung : Bool) : Anwendung :=
  if umgehungBao22 || hauptbeweggrundSteuerumgehung then .versagt else .angewendet

/-- Befund (§ 44): Die Versagung folgt aus jedem der beiden Gründe; beide verneint, wird das Gesetz angewendet. -/
theorem missbrauch_versagt_alles (a b : Bool) : missbrauch a b = .versagt ↔ (a = true ∨ b = true) := by
  unfold missbrauch
  cases a <;> cases b <;> simp

/-- Beispiel: Alle vier Kombinationen. -/
theorem beispiel_missbrauch :
    missbrauch false false = .angewendet ∧ missbrauch true false = .versagt ∧
    missbrauch false true = .versagt ∧ missbrauch true true = .versagt := by
  decide

end AustrianLawLean.UmgrStG.Allgemein
