import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Pflichtversicherung freiberuflich Selbständiger (§§ 2, 5, 5b FSVG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Freiberuflichen-Sozialversicherungsgesetz,
BGBl. Nr. 624/1978, Gesetzesnummer 10008423: § 2 (`NOR40254613`), § 5 (`NOR40146605`), § 5b (`NOR12098441`).

Zitate:
* **§ 2 Abs 1 FSVG:** „Auf Grund dieses Bundesgesetzes sind, soweit es sich um natürliche Personen handelt, in der
  Pensionsversicherung der in der gewerblichen Wirtschaft selbständig Erwerbstätigen pflichtversichert: 1. die Mitglieder
  der Österreichischen Apothekerkammer in der Abteilung für selbständige Apotheker; 2. die Mitglieder der Österreichischen
  Patentanwaltskammer; 3. die Mitglieder der Architekten- und Ingenieurkonsulentenkammern nach § 1 Abs. 1 Z 1 des
  Ziviltechnikerkammergesetzes 1993, BGBl. Nr. 157/1994, im Folgenden kurz ZiviltechnikerInnen.“
* **§ 2 Abs 2 FSVG:** „Auf Grund dieses Bundesgesetzes sind, soweit es sich um natürliche Personen handelt, in der
  Unfall- und Pensionsversicherung der in der gewerblichen Wirtschaft selbständig Erwerbstätigen pflichtversichert: 1. die
  ordentlichen Kammerangehörigen einer Ärztekammer, wenn sie freiberuflich tätig und nicht als Wohnsitzärzte (§ 47 des
  Ärztegesetzes 1998, BGBl. I Nr. 169) in die Ärzteliste eingetragen sind; 2. die Mitglieder der Österreichischen
  Zahnärztekammer, ausgenommen Angehörige des Dentistenberufs, wenn sie freiberuflich tätig und nicht als
  Wohnsitzzahnärzte/Wohnsitzzahnärztinnen (§ 29 des Zahnärztegesetzes, BGBl. I Nr. 126/2005) in die Zahnärzteliste
  eingetragen sind.“
* **§ 2 Abs 2a FSVG:** „Eine freiberufliche Tätigkeit nach Abs. 2 ist auch 1. eine Tätigkeit im Rahmen einer Gruppenpraxis
  nach § 52a Abs. 1 Z 1 ÄrzteG 1998 bzw. nach § 26 Abs. 1 Z 1 ZÄG oder als (geschäftsführende/r) Gesellschafter/in einer
  Gruppenpraxis nach § 52a Abs. 1 Z 2 ÄrzteG 1998 bzw. nach § 26 Abs. 1 Z 2 ZÄG; 2. die Behandlung von Pfleglingen der
  Sonderklasse im Sinne des § 49 Abs. 3 Z 26 ASVG sowie die Tätigkeit als Notarzt/Notärztin im Sinne des § 49 Abs. 3
  Z 26a ASVG; 3. eine Tätigkeit nach § 47a Abs. 4 und 5 ÄrzteG 1998; 4. die ärztliche Behandlung von Insassen und
  Insassinnen von Justizanstalten im Sinne des § 49 Abs. 3 Z 26b ASVG.“
* **§ 2 Abs 3 FSVG:** „Die Pflichtversicherung in der Pensionsversicherung besteht nur, wenn sie das 15. Lebensjahr
  vollendet haben.“
* **§ 5 FSVG:** „Von der Pflichtversicherung in der Pensionsversicherung nach § 2 sind ausgenommen 1. Personen im Sinne des
  § 2 Abs. 2, die die Nichtausübung ihrer freiberuflichen Tätigkeit (Schließung der Ordination) der Ärztekammer oder der
  Österreichischen Zahnärztekammer angezeigt haben; 2. Personen im Sinne des § 2 Abs. 1 Z 1 und 2 sowie des Abs. 2, die auf
  Grund einer Beschäftigung in einem öffentlich-rechtlichen oder privatrechtlichen Dienstverhältnis zu einer
  öffentlich-rechtlichen Körperschaft oder zu von solchen Körperschaften verwalteten Betrieben, Anstalten, Stiftungen und
  Fonds stehen, wenn ihnen aus ihrem Dienstverhältnis die Anwartschaft auf Ruhe- und Versorgungsgenuß zusteht, oder die auf
  Grund eines solchen Dienstverhältnisses einen Ruhegenuß beziehen; 3. Angehörige der Orden und Kongregationen der
  Katholischen Kirche sowie der Anstalten der Evangelischen Diakonie; 4. Personen im Sinne des § 2 Abs. 1 Z 3, die das
  Ruhen ihrer Berufsbefugnis angezeigt haben.“
* **§ 5b FSVG:** „Von der Pflichtversicherung in der Unfallversicherung nach § 2 sind ausgenommen: Angehörige der Orden und
  Kongregationen der Katholischen Kirche sowie der Anstalten der Evangelischen Diakonie.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "FSVG §2" --gericht Vwgh --text` (35 Treffer; im Review alle 35 mit Text geladen, die Rechtssätze
von Hand nur im Anfang durchgesehen, keiner davon widerspricht den Aussagen des Modells erkennbar; darunter die vier unten
verwendeten) sowie `"FSVG §5"` (13 Treffer, daraus die zwei unter „Nicht modelliert“ genannten) und `--gericht Justiz`
(1 Treffer, RS0058895, zum früheren ASVG-Verweis, hier nicht verwendet). Die Aussagen stehen im Wortlaut der Rechtssätze:
* **VwGH 4. 5. 2017, Ro 2014/08/0060** (ECLI:AT:VWGH:2017:RO2014080060.J01), Rechtssatz: »§ 5 Z 2 FSVG bezieht sich zwar auf
  die in § 2 Abs. 1 Z 1 und Z 2 sowie Abs. 2 FSVG angeführten Berufsgruppen, nicht jedoch auf Ziviltechniker im Sinn des § 2
  Abs. 1 Z 3 FSVG. Diese sind daher nicht gemäß § 5 Z 2 FSVG von der Pflichtversicherung in der Pensionsversicherung
  ausgenommen.« Das Modell folgt dem (`pv_ziviltechniker_oeffDienst_egal`); der Wortlaut von § 5 Z 2 sagt dasselbe, die
  Entscheidung schließt die Analogie aus (RS ECLI:AT:VWGH:2017:RO2014080060.J02).
* **VwGH 13. 8. 2003, 2000/08/0140** (ECLI:AT:VWGH:2003:2000080140.X01), Rechtssatz: »Die Prämisse, dass § 5 Z. 2 FSVG auf den Bezug
  einer "Beamtenpension" abstelle, trifft nicht zu. Der Gesetzgeber ging vielmehr davon aus, dass es privatrechtliche
  Dienstverhältnisse zu Gebietskörperschaften gibt, aus denen ein Anspruch auf einen Ruhe- und Versorgungsgenuss entsteht […].« Das
  Modell verlangt deshalb für die Ausnahme nur das Dienstverhältnis mit Anwartschaft auf Ruhe- und Versorgungsgenuss
  (`oeffDienst`), nicht ein öffentlich-rechtliches.
* **VwGH 2. 6. 2022, Ra 2022/08/0069** (ECLI:AT:VWGH:2022:RA2022080069.L01), Rechtssatz: »Auf Wohnsitzärzte wird in § 2 Abs. 2
  Z 1 FSVG explizit Bedacht genommen, indem sie aus der Pflichtversicherung nach dem FSVG ausgenommen werden, was den
  Anwendungsbereich des Pflichtversicherungstatbestandes nach § 2 Abs. 1 Z 4 GSVG 1978 eröffnet.« Das Modell sagt für den
  Wohnsitzarzt nur, dass er nach dem FSVG nicht pflichtversichert ist (`wohnsitzarzt_nicht_fsvg`); die Pflicht nach dem GSVG ist nicht
  modelliert.
* **VwGH 7. 10. 2015, Ro 2015/08/0021** (ECLI:AT:VWGH:2015:RO2015080021.J01), Stammrechtssatz: Wer mehreren Berufsgruppen
  angehört, ist jeder Gruppe zuzuordnen; eine Doppelversicherung ist verfassungsrechtlich unbedenklich. Das Modell prüft nur
  die Pflicht nach dem FSVG und sagt zum Zusammentreffen mit anderen Pflichtversicherungen nichts.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* **Die Ausnahme für Beschäftigte der öffentlichen Hand gilt nicht für Ziviltechniker
  (`pv_ziviltechniker_oeffDienst_egal`):** Eine Ärztin, ein Apotheker oder eine Patentanwältin im Dienstverhältnis zu einer
  öffentlich-rechtlichen Körperschaft mit Pensionsanwartschaft ist von der Pensionsversicherung nach dem FSVG ausgenommen
  (§ 5 Z 2; im Modell an Beispielen für Apotheker und Ärztin gezeigt, für alle Gruppen aus dem Wortlaut abgeleitet), eine
  Ziviltechnikerin in derselben Lage nicht (VwGH Ro 2014/08/0060; bewiesen für alle Ziviltechniker: `pv_ziviltechniker_oeffDienst_egal`). Unter denselben Voraussetzungen bleibt die
  Ärztin in der Unfallversicherung pflichtversichert (`oeffDienst_arzt_nur_unfall`), denn § 5 nimmt nur von der
  Pensionsversicherung aus.
* **Unfallversicherung gibt es nur für Ärzte und Zahnärzte (`uv_nur_aerzte`):** § 2 Abs 1 nennt für Apotheker,
  Patentanwälte und Ziviltechniker nur die Pensionsversicherung.
* **Eine Ausnahme oder das Alter unter 15 entscheidet auch dann, wenn die freiberufliche Tätigkeit offen ist
  (`pv_ausnahme_schlaegt_offen`, `pv_unter15_nie_offen`):** Feststehende Ausschlüsse gehen der offenen Wertung vor.
* **Die Tätigkeiten nach Abs 2a gelten als freiberuflich (`abs2a_freiberuflich`, ausgewiesen: Entfaltung von `freiberuflichWert`)**, auch wenn die Frage, ob die Tätigkeit
  freiberuflich ist, sonst offen wäre.
* **Altersgrenze der Pensionsversicherung (`pv_grenze_15`):** Mit vollendeten 14 Jahren keine, mit vollendeten 15 Jahren
  Pflichtversicherung in der Pensionsversicherung.
* **Monotonie (`pv_monoton_freiberuflich`):** Wer die offene Wertung „freiberuflich tätig“ entscheidet, ändert nie ein bereits
  festes Ergebnis.

**Annahmen:** (1) Tatsachen sind Pflichtfelder ohne Voreinstellung, die Wertung `freiberuflich` hat die Voreinstellung
`.offen`. (2) Die Kammermitgliedschaft (bei Ärzten die als ordentliche Kammerangehörige, bei Apothekern in der Abteilung für selbständige
Apotheker) ist als Tatsache eingegeben, nicht berechnet. (3) § 2 Abs 1 und 2 gelten nur für natürliche Personen; das Modell setzt das voraus (das Feld `alter` gibt es nur für sie). (4) Wenn mehrere Ausnahmen des § 5 zugleich zutreffen, nennt das Ergebnis
die erste nach der Reihenfolge der Ziffern; ob eine Ausnahme zutrifft, ändert das nicht.

## Nicht modelliert

* Beginn und Ende der Pflichtversicherung (§ 6, siehe `FSVG.Beitrag`), Beitragsgrundlage und Beitrag (§§ 3, 7, 8, ebenda).
* Das Zusammentreffen mit anderen Pflichtversicherungen (GSVG, ASVG), die Pflichtversicherung der Wohnsitzärzte nach dem GSVG.
* Ob ein Dienstverhältnis zum öffentlichen Dienst eines anderen EU-Mitgliedstaats die Ausnahme nach § 5 Z 2 begründet (Eingabe
  `oeffDienst`; VwGH 98/08/0059, ECLI:AT:VWGH:1998:1998080059.X01, Rechtssatz: »§ 5 Z 2 FSVG ist gemeinschaftskonform dahin
  auszulegen, daß die darin vorgesehene Ausnahme von der Pflichtversicherung bei Vorliegen aller übrigen Voraussetzungen auch auf
  Angehörige des öffentlichen Dienstes eines Mitgliedstaates der Europäischen Union anzuwenden ist […].«).
* Was ein »Ruhegenuss« im Sinn des § 5 Z 2 ist: nur Pensionsleistungen auf Grund dienst- und pensionsrechtlicher Vorschriften mit Grund in
  einem Dienstverhältnis zu den im Gesetz genannten Dienstgebern, nicht jede Pension (VwGH 7. 8. 2002, 99/08/0068,
  ECLI:AT:VWGH:2002:1999080068.X02); das Modell nimmt das Feld `oeffDienst` als gegebene Tatsache.
* Die übrigen Übergangsbestimmungen (Art. II der Novellen). § 33 Abs 4 (Ziviltechniker mit Eigenpension 2013) und die
  fortwirkende Befreiung nach § 27 Abs 3 stehen in `FSVG.Einbeziehung.pvMitUebergang`; `pv` kennt sie nicht.
* Die Krankenversicherung: § 2 begründet nach seinem Wortlaut keine Krankenversicherung, obwohl § 5a und § 6 von ihr sprechen; das
  Modell trifft dazu keine Aussage (§ 4 betrifft die Krankenversicherung der Pensionisten).
* Was „freiberuflich tätig“ außerhalb von Abs 2a bedeutet, und die Voraussetzungen der Kammerzugehörigkeit (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 5, 5b FSVG, VwGH Ro 2014/08/0060, Ra 2022/08/0069 | `pv_ziviltechniker_oeffDienst_egal`, `pv_ausnahme_schlaegt_offen`, `pv_monoton_freiberuflich`

namespace AustrianLawLean.FSVG.Pflichtversicherung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Die Berufsgruppen des § 2: Apotheker (Abs 1 Z 1), Patentanwälte (Abs 1 Z 2), Ziviltechniker (Abs 1 Z 3), Ärzte
    (Abs 2 Z 1), Zahnärzte (Abs 2 Z 2). -/
inductive Gruppe where
  /-- § 2 Abs 1 Z 1: Mitglied der Apothekerkammer in der Abteilung für selbständige Apotheker. -/
  | apotheker
  /-- § 2 Abs 1 Z 2: Mitglied der Patentanwaltskammer. -/
  | patentanwalt
  /-- § 2 Abs 1 Z 3: Mitglied einer Architekten- und Ingenieurkonsulentenkammer. -/
  | ziviltechniker
  /-- § 2 Abs 2 Z 1: ordentliche Kammerangehörige einer Ärztekammer. -/
  | arzt
  /-- § 2 Abs 2 Z 2: Mitglied der Zahnärztekammer. -/
  | zahnarzt
  deriving DecidableEq, Repr

/-- Die Lage einer Person für die Prüfung nach §§ 2, 5, 5b FSVG. Alle Tatsachen sind Pflichtfelder. -/
structure Lage where
  /-- Die Berufsgruppe nach § 2. -/
  gruppe : Gruppe
  /-- Mitglied der für die Gruppe genannten Kammer (§ 2 Abs 1 Z 1 bis 3, Abs 2 Z 1 und 2). -/
  kammermitglied : Bool
  /-- Nur Zahnärzte: Angehörige des Dentistenberufs sind ausgenommen (§ 2 Abs 2 Z 2). -/
  dentist : Bool
  /-- Nur Ärzte und Zahnärzte: als Wohnsitzarzt oder Wohnsitzzahnarzt in die Liste eingetragen (§ 2 Abs 2 Z 1 und 2). -/
  wohnsitzarzt : Bool
  /-- Die Tätigkeit ist freiberuflich (§ 2 Abs 2 Z 1 und 2): eine Wertung, offen, wenn nichts feststeht. -/
  freiberuflich : Wertung := .offen
  /-- Eine Tätigkeit nach § 2 Abs 2a Z 1 bis 4 wird ausgeübt (Gruppenpraxis, Sonderklasse, Notarzt, Justizanstalt). -/
  abs2a : Bool
  /-- Vollendete Lebensjahre (§ 2 Abs 3). -/
  alter : Nat
  /-- § 5 Z 1: Nichtausübung der freiberuflichen Tätigkeit (Schließung der Ordination) wurde der Kammer angezeigt. -/
  ordinationGeschlossen : Bool
  /-- § 5 Z 2: Dienstverhältnis zu einer öffentlich-rechtlichen Körperschaft (oder deren Betrieben und so weiter) mit
      Anwartschaft auf Ruhe- und Versorgungsgenuss oder Bezug eines Ruhegenusses
      Das Dienstverhältnis kann auch eines zum öffentlichen Dienst eines anderen EU-Mitgliedstaats sein (VwGH 8. 9. 1998,
      98/08/0059, ECLI:AT:VWGH:1998:1998080059.X01: die Ausnahme ist gemeinschaftskonform auch auf dessen Angehörige anzuwenden;
      hier nicht gesondert modelliert, das Feld sagt nur, ob die Ausnahmevoraussetzung vorliegt). -/
  oeffDienst : Bool
  /-- § 5 Z 3, § 5b: Angehörige der Orden und Kongregationen der Katholischen Kirche oder der Anstalten der Evangelischen
      Diakonie. -/
  orden : Bool
  /-- § 5 Z 4: Das Ruhen der Berufsbefugnis wurde angezeigt. -/
  ruhenBerufsbefugnis : Bool
  deriving DecidableEq, Repr

/-- Welche Ausnahme des § 5 greift (§ 5 Z 1 bis 4). -/
inductive Ausnahme where
  /-- § 5 Z 1. -/
  | z1Ordination
  /-- § 5 Z 2. -/
  | z2OeffDienst
  /-- § 5 Z 3 (für die Unfallversicherung § 5b). -/
  | z3Orden
  /-- § 5 Z 4. -/
  | z4Ruhen
  deriving DecidableEq, Repr

/-- Ergebnis für einen Versicherungszweig. `offen` heißt: Es steht nicht fest, ob die Tätigkeit freiberuflich ist. -/
inductive Pflicht where
  /-- Pflichtversichert nach dem FSVG. -/
  | pflichtversichert
  /-- Nicht pflichtversichert nach dem FSVG (Grund: kein Tatbestand, Alter oder Ausnahme; siehe `tatbestandPv`,
      `ausnahmePv`). -/
  | nichtVersichert
  /-- Offen: hängt an der offenen Wertung `freiberuflich`. -/
  | offen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp (`Grundlagen.WertungSchnittstelle`): genau `offen` ist offen. -/
instance : Verfeinerbar Pflicht := Verfeinerbar.flach Pflicht.offen

/-- § 2 Abs 2a: Eine Tätigkeit nach Z 1 bis 4 „ist auch“ freiberuflich; steht das fest, ist die Wertung `ja`, sonst gilt
    die eingegebene Wertung. -/
def freiberuflichWert (l : Lage) : Wertung := if l.abs2a then .ja else l.freiberuflich

/-- § 2 Abs 1 und Abs 2 (Pensionsversicherung): Erfüllt die Lage einen Versicherungstatbestand? Apotheker, Patentanwälte,
    Ziviltechniker: Kammermitglied (Abs 1). Ärzte: Kammerangehöriger, freiberuflich tätig und nicht Wohnsitzarzt (Abs 2 Z 1);
    Zahnärzte zusätzlich nicht Dentist (Abs 2 Z 2). -/
def tatbestandPv (l : Lage) : Wertung :=
  match l.gruppe with
  | .apotheker | .patentanwalt | .ziviltechniker => Wertung.ofBool l.kammermitglied
  | .arzt => Wertung.und (Wertung.ofBool (l.kammermitglied && !l.wohnsitzarzt)) (freiberuflichWert l)
  | .zahnarzt =>
    Wertung.und (Wertung.ofBool (l.kammermitglied && !l.dentist && !l.wohnsitzarzt)) (freiberuflichWert l)

/-- § 2 Abs 2 (Unfallversicherung): nur Ärzte und Zahnärzte; die Voraussetzungen sind dieselben wie in der
    Pensionsversicherung. -/
def tatbestandUv (l : Lage) : Wertung :=
  match l.gruppe with
  | .apotheker | .patentanwalt | .ziviltechniker => .nein
  | .arzt | .zahnarzt => tatbestandPv l

/-- § 5 Z 1 bis 4: Welche Ausnahme von der Pensionsversicherung trifft zu (in der Reihenfolge der Ziffern)?
    Z 1 gilt für Personen nach § 2 Abs 2 (Ärzte, Zahnärzte), Z 2 für Abs 1 Z 1 und 2 sowie Abs 2 (nicht für
    Ziviltechniker), Z 3 für alle, Z 4 nur für Ziviltechniker (Abs 1 Z 3). -/
def ausnahmePv (l : Lage) : Option Ausnahme :=
  let aerzte := l.gruppe == .arzt || l.gruppe == .zahnarzt
  if aerzte && l.ordinationGeschlossen then some .z1Ordination
  else if l.gruppe != .ziviltechniker && l.oeffDienst then some .z2OeffDienst
  else if l.orden then some .z3Orden
  else if l.gruppe == .ziviltechniker && l.ruhenBerufsbefugnis then some .z4Ruhen
  else none

/-- Hilfsfunktion zu `pv`: Das Ergebnis der Pensionsversicherung bei gegebenem Tatbestandswert `t`. Feststehende Ausschlüsse
    (Tatbestand `nein`, Alter unter 15, eine Ausnahme nach § 5) gehen der offenen Wertung vor. -/
def pvBei (l : Lage) (t : Wertung) : Pflicht :=
  if t = .nein ∨ l.alter < 15 ∨ (ausnahmePv l).isSome then .nichtVersichert
  else match t with
    | .ja => .pflichtversichert
    | _ => .offen

/-- Pflichtversicherung in der Pensionsversicherung nach § 2 (Tatbestand), § 5 (Ausnahmen) und § 2 Abs 3 (Altersgrenze). -/
def pv (l : Lage) : Pflicht := pvBei l (tatbestandPv l)

/-- Pflichtversicherung in der Unfallversicherung nach § 2 Abs 2 mit der Ausnahme des § 5b (nur Orden und Anstalten der
    Diakonie); eine Altersgrenze gibt es dort nicht (§ 2 Abs 3 betrifft nur die Pensionsversicherung). -/
def uv (l : Lage) : Pflicht :=
  if tatbestandUv l = .nein ∨ l.orden then .nichtVersichert
  else match tatbestandUv l with
    | .ja => .pflichtversichert
    | _ => .offen

/-! ## Beispiele (jeder Ausgang wird erreicht) -/

/-- Beispiel einer Person ohne Ausnahme (ausdrücklich gesetzte Tatsachen): Apotheker, 40 Jahre. -/
def musterApotheker : Lage :=
  { gruppe := .apotheker, kammermitglied := true, dentist := false, wohnsitzarzt := false, abs2a := false,
    alter := 40, ordinationGeschlossen := false, oeffDienst := false, orden := false, ruhenBerufsbefugnis := false }

/-- Beispiel: Ärztin mit eigener Ordination, 45 Jahre, Tätigkeit freiberuflich (Wertung `ja`). -/
def musterAerztin : Lage :=
  { musterApotheker with gruppe := .arzt, freiberuflich := .ja, alter := 45 }

/-- Beispiel: Ärztin im Landesdienst mit Pensionsanwartschaft und Wahlarztpraxis. -/
def musterAerztinLandesdienst : Lage := { musterAerztin with oeffDienst := true }

example : pv musterApotheker = .pflichtversichert := by decide
example : uv musterApotheker = .nichtVersichert := by decide
example : pv musterAerztin = .pflichtversichert ∧ uv musterAerztin = .pflichtversichert := by decide
example : pv { musterApotheker with kammermitglied := false } = .nichtVersichert := by decide
example : pv { musterApotheker with alter := 14 } = .nichtVersichert := by decide
example : pv { musterApotheker with ordinationGeschlossen := true } = .pflichtversichert := by decide
example : pv { musterAerztin with ordinationGeschlossen := true } = .nichtVersichert := by
  decide
example : pv musterAerztinLandesdienst = .nichtVersichert := by decide
example : pv { musterApotheker with orden := true } = .nichtVersichert := by decide
example : pv { musterApotheker with gruppe := .ziviltechniker, ruhenBerufsbefugnis := true } =
    .nichtVersichert := by decide
example : pv { musterAerztin with freiberuflich := .offen } = .offen := by decide
example : pv { musterAerztin with freiberuflich := .nein } = .nichtVersichert := by decide

/-- § 2 Abs 3, beide Seiten der Grenze: mit vollendeten 14 Jahren keine, mit vollendeten 15 Jahren Pflichtversicherung in
    der Pensionsversicherung (Apotheker ohne Ausnahme). -/
theorem pv_grenze_15 :
    pv { musterApotheker with alter := 14 } = .nichtVersichert ∧
    pv { musterApotheker with alter := 15 } = .pflichtversichert := by decide

/-- § 5b (Orden: keine Unfallversicherung, auch bei offener Wertung vor dem Offen-Ausgang) und keine Altersgrenze 15 in der
    Unfallversicherung (Beispiele an `musterAerztin`). -/
theorem uv_orden_alter_beispiel :
    uv { musterAerztin with orden := true } = .nichtVersichert ∧
    uv { musterAerztin with orden := true, freiberuflich := .offen } = .nichtVersichert ∧
    uv { musterAerztin with alter := 14 } = .pflichtversichert := by decide

/-- § 2 Abs 2 Z 1, Beispiel an `musterAerztin`: Ein Wohnsitzarzt ist nach dem FSVG nicht pflichtversichert, weder in der Pensions- noch in der
    Unfallversicherung (VwGH Ra 2022/08/0069; die Pflicht nach dem GSVG ist nicht modelliert). -/
theorem wohnsitzarzt_nicht_fsvg :
    pv { musterAerztin with wohnsitzarzt := true } = .nichtVersichert ∧
    uv { musterAerztin with wohnsitzarzt := true } = .nichtVersichert := by decide

/-- § 2 Abs 2 Z 2, Beispiel (Zahnarzt nach `musterAerztin`): Ein Dentist ist als Zahnarzt nicht pflichtversichert, ein Zahnarzt ohne Dentistenberuf schon. -/
theorem dentist_nicht_fsvg :
    pv { musterAerztin with gruppe := .zahnarzt, dentist := true } = .nichtVersichert ∧
    pv { musterAerztin with gruppe := .zahnarzt, dentist := false } = .pflichtversichert := by decide

/-- § 2 Abs 2a: Wer eine Tätigkeit nach Abs 2a ausübt, gilt als freiberuflich tätig; das macht eine sonst offene Wertung
    `ja` (Beispiel: Gesellschafterin einer Gruppenpraxis). -/
theorem abs2a_freiberuflich (l : Lage) (h : l.abs2a = true) : freiberuflichWert l = .ja := by
  simp [freiberuflichWert, h]

/-- Beispiel zu `abs2a_freiberuflich`: Eine Ärztin mit offener Wertung, die in einer Gruppenpraxis tätig ist, ist pflichtversichert. -/
example : pv { musterAerztin with freiberuflich := .offen, abs2a := true } = .pflichtversichert := by decide

/-- § 2 Abs 1 gegenüber Abs 2: Apotheker, Patentanwälte und Ziviltechniker haben keine Pflichtversicherung in der
    Unfallversicherung nach dem FSVG (für jede Lage, ausdrücklich nicht für Ärzte und Zahnärzte). -/
theorem uv_nur_aerzte (l : Lage) (h : l.gruppe = .apotheker ∨ l.gruppe = .patentanwalt ∨ l.gruppe = .ziviltechniker) :
    uv l = .nichtVersichert := by
  rcases h with h | h | h <;> simp [uv, tatbestandUv, h]

/-- **Rechtsprechungssatz (VwGH 4. 5. 2017, Ro 2014/08/0060, ECLI:AT:VWGH:2017:RO2014080060.J01):** Das Dienstverhältnis zu
    einer öffentlich-rechtlichen Körperschaft (§ 5 Z 2) ändert für Ziviltechniker nichts: das Ergebnis der
    Pensionsversicherung ist für jeden Wert von `oeffDienst` dasselbe. -/
theorem pv_ziviltechniker_oeffDienst_egal (l : Lage) (h : l.gruppe = .ziviltechniker) (b : Bool) :
    pv { l with oeffDienst := b } = pv { l with oeffDienst := false } := by
  have e : ausnahmePv { l with oeffDienst := b } = ausnahmePv { l with oeffDienst := false } := by
    simp [ausnahmePv, h]
  have t : tatbestandPv { l with oeffDienst := b } = tatbestandPv { l with oeffDienst := false } := by
    simp [tatbestandPv, h]
  unfold pv
  rw [t]
  simp only [pvBei, e]

/-- Beispiel zu `pv_ziviltechniker_oeffDienst_egal`: Ein Ziviltechniker im öffentlichen Dienst mit Pensionsanwartschaft ist
    pensionsversichert, eine Apothekerin mit demselben Dienstverhältnis nicht. -/
example :
    pv { musterApotheker with gruppe := .ziviltechniker, oeffDienst := true } = .pflichtversichert ∧
    pv { musterApotheker with oeffDienst := true } = .nichtVersichert := by decide

/-- § 5 Z 2 nimmt nur von der Pensionsversicherung aus: Die Ärztin im Landesdienst bleibt in der Unfallversicherung
    pflichtversichert (Beispiel). -/
theorem oeffDienst_arzt_nur_unfall :
    pv musterAerztinLandesdienst = .nichtVersichert ∧
    uv musterAerztinLandesdienst = .pflichtversichert := by decide

/-- **Feststehend schlägt offen (Alter):** Wer das 15. Lebensjahr nicht vollendet hat, hat nie ein offenes oder
    „pflichtversichert“-Ergebnis in der Pensionsversicherung, auch bei offener Wertung `freiberuflich`. -/
theorem pv_unter15_nie_offen (l : Lage) (h : l.alter < 15) : pv l ≠ .offen ∧ pv l ≠ .pflichtversichert := by
  simp [pv, pvBei, h]

/-- **Feststehend schlägt offen (Ausnahme):** Trifft eine Ausnahme nach § 5 zu, ist das Ergebnis nie `offen` und nie
    „pflichtversichert“, auch bei offener Wertung `freiberuflich`. -/
theorem pv_ausnahme_schlaegt_offen (l : Lage) (h : (ausnahmePv l).isSome = true) :
    pv l ≠ .offen ∧ pv l ≠ .pflichtversichert := by
  simp [pv, pvBei, h]

/-- Beispiel zu `pv_ausnahme_schlaegt_offen`: Die Ärztin im Landesdienst mit offener Wertung `freiberuflich` ist
    nicht pflichtversichert, nicht offen; die Ausnahme ist § 5 Z 2. -/
example : ausnahmePv { musterAerztinLandesdienst with freiberuflich := .offen } = some .z2OeffDienst ∧
    pv { musterAerztinLandesdienst with freiberuflich := .offen } = .nichtVersichert := by
  decide

/-- Die Ausnahmen des § 5 im Einzelnen: die Ausnahme nach § 5 Z 1 (Schließung der Ordination) gibt es nur für Ärzte und Zahnärzte,
    die nach § 5 Z 3 (Orden) für jede Gruppe, die nach § 5 Z 4 (Ruhen der Berufsbefugnis) nur für Ziviltechniker; die nach § 5 Z 2 zeigt
    das Beispiel davor. -/
example :
    ausnahmePv { musterAerztin with ordinationGeschlossen := true } = some .z1Ordination ∧
    ausnahmePv { musterApotheker with ordinationGeschlossen := true } = none ∧
    ausnahmePv { musterApotheker with orden := true } = some .z3Orden ∧
    ausnahmePv { musterApotheker with gruppe := .ziviltechniker, ruhenBerufsbefugnis := true } = some .z4Ruhen ∧
    ausnahmePv { musterApotheker with ruhenBerufsbefugnis := true } = none := by decide

/-- Hilfssatz: `pvBei` ist monoton im Tatbestandswert (feststehende Ausschlüsse hängen nicht an ihm). -/
theorem pvBei_monoton (l : Lage) (t t' : Wertung) (h : Wertung.Verfeinert t t') :
    pvBei l t = Pflicht.offen ∨ pvBei l t = pvBei l t' := by
  rcases h with rfl | rfl
  · by_cases hc : l.alter < 15 ∨ (ausnahmePv l).isSome = true
    · right; rcases hc with hc | hc <;> simp [pvBei, hc]
    · left
      have h1 : ¬ l.alter < 15 := fun h => hc (Or.inl h)
      have h2 : ¬ (ausnahmePv l).isSome = true := fun h => hc (Or.inr h)
      simp [pvBei, h1, h2]
  · exact Or.inr rfl

/-- Hilfssatz: Die Tatbestandswertung ist monoton in der Wertung `freiberuflich`. -/
theorem tatbestandPv_monoton (l : Lage) (a b : Wertung) (h : Wertung.Verfeinert a b) :
    Wertung.Verfeinert (tatbestandPv { l with freiberuflich := a }) (tatbestandPv { l with freiberuflich := b }) := by
  have hf : Wertung.Verfeinert (freiberuflichWert { l with freiberuflich := a })
      (freiberuflichWert { l with freiberuflich := b }) := by
    unfold freiberuflichWert
    by_cases h2 : l.abs2a = true
    · simp [h2]; exact Wertung.verfeinert_refl _
    · simpa [h2] using h
  unfold tatbestandPv
  cases l.gruppe
  · exact Wertung.verfeinert_refl _
  · exact Wertung.verfeinert_refl _
  · exact Wertung.verfeinert_refl _
  · exact Wertung.und_mono (Wertung.verfeinert_refl _) hf
  · exact Wertung.und_mono (Wertung.verfeinert_refl _) hf

/-- **Monotonie:** Entscheidet man die offene Wertung `freiberuflich`, verfeinert sich das Ergebnis der
    Pensionsversicherung (aus `offen` wird ein Wert, ein Wert bleibt). -/
theorem pv_monoton_freiberuflich (l : Lage) : Monoton (fun w : Wertung => pv { l with freiberuflich := w }) := by
  intro a b h
  show pv { l with freiberuflich := a } = Pflicht.offen ∨ pv { l with freiberuflich := a } = pv { l with freiberuflich := b }
  have hm := tatbestandPv_monoton l a b h
  have hp := pvBei_monoton { l with freiberuflich := a } _ _ hm
  have e : ausnahmePv { l with freiberuflich := a } = ausnahmePv { l with freiberuflich := b } := rfl
  rcases hp with hp | hp
  · exact Or.inl hp
  · right
    unfold pv
    rw [hp]
    simp only [pvBei, e]

end AustrianLawLean.FSVG.Pflichtversicherung
