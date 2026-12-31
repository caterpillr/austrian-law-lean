import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Landeslehrerinnen- und -lehrer-Diensthoheitsgesetz 1995: Beschlussfähigkeit, Einberufung, Bestellung, Schulleitung, Übergang

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Burgenländisches Landeslehrerinnen und -lehrer Diensthoheitsgesetz 1995 (Gesetzesnummer 10000393), geltende Fassung am
30. Dezember 2026 (Text aus dem Zwischenspeicher des Projekts, Sammelabruf der Gruppe, 30. Dezember 2026). Dokumentnummern der modellierten
Paragraphen (geltende Fassung): § 6a `LBG40016245` (seit 1. 8. 2014), § 16 `LBG40028853` (seit 1. 1. 2026), § 17 `LBG40027395` (seit 30. 11. 2024).

## Geltungsbeginn

* **§ 16** gilt in der Fassung ab 1. Jänner 2026. Die Fassung bis 31. Dezember 2025 ist nicht abgeglichen. Die Funktionen
  `einberufungRechtzeitig` und `bindungAnVorschlag` geben für einen Tag vor `geltungsbeginnBgld` (1. Jänner 2026) `offen` aus; `beschlussBgld` und
  `beschlussfaehigWertung` haben kein Datum und gelten nur für die geltende Fassung.
* **§ 6a** gilt in der Fassung seit 1. August 2014 (LGBl. Nr. 32/2014).
* **§ 17 Abs 7** ist das Übergangsrecht zu den Disziplinarkommissionen des Landesschulrats (Inkrafttreten der Fassung LGBl. Nr. 25/2019 am
  1. Jänner 2019).

## Zitate

* **§ 16 Abs 4:** „Die Vertreter der Landeslehrer sind von der Landesregierung auf Vorschlag des zuständigen Zentralausschusses der Landeslehrer nach
  Ablauf jeder Gesetzgebungsperiode des Landtages neu zu bestellen; die Funktionsperiode der bestellten Mitglieder endet mit der gültigen Bestellung
  der neuen Kommissionsmitglieder. Unterläßt der Zentralausschuß innerhalb von zwei Monaten nach der Wahl des Landtages die Ausübung des ihm
  zustehenden Vorschlagsrechtes, ist die Landesregierung bei der Bestellung der Mitglieder an keinen Vorschlag gebunden.“
* **§ 16 Abs 5:** „Für jeden Vertreter der Landeslehrer ist in gleicher Weise ein Ersatzmitglied zu bestellen. Ein Ersatzmitglied tritt ein, wenn ein
  Mitglied ausscheidet, verhindert ist oder sich das Verfahren auf das Mitglied selbst bezieht.“
* **§ 16 Abs 6:** „Zu bestellen sind nur Landeslehrer, die disziplinär unbescholten sind und gegen welche kein Verfahren zur Beendigung des
  Dienstverhältnisses anhängig ist.“
* **§ 16 Abs 7:** „Der Vorsitzende (Stellvertreter) hat die Kommission nach Bedarf mindestens acht Tage vor einer Sitzung nachweislich unter Bekanntgabe
  der Beratungsgegenstände einzuberufen.“
* **§ 16 Abs 8:** „Die Beschlußfähigkeit der Leistungsfeststellungs- und der Disziplinarkommissionen ist auch dann noch gegeben, wenn bei Kommissionen,
  denen vier Lehrervertreter angehören, ein oder zwei Vertreter der Landeslehrer nicht anwesend sind und bei Kommissionen, denen zwei Lehrervertreter
  angehören, ein Vertreter der Landeslehrer nicht anwesend ist. Die Beschlüsse werden mit einfacher Stimmenmehrheit gefaßt. Der Vorsitzende gibt seine
  Stimme zuletzt ab. Bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden.“
* **§ 6a:** „Der Schulleiterin oder dem Schulleiter obliegt hinsichtlich der an der Schule als Stammschule verwendeten Lehrpersonen a) die Gewährung eines
  Sonder- oder Karenzurlaubes bis zu einem Tag; b) die Gewährung einer Pflegefreistellung bis zu einem Tag; c) die Freistellung für Fort- und
  Weiterbildungen bis zu einem Tag; d) die Führung der personenbezogenen Daten.“
* **§ 17 Abs 7 Satz 2:** „Verfahren, die vor dem Zeitpunkt des Inkrafttretens dieses Gesetzes bei den nach dem Burgenländischen Landeslehrerinnen und
  -lehrer Diensthoheitsgesetz 1995 – Bgld. LDHG, LGBl. Nr. 62/1995, in der Fassung des Gesetzes LGBl. Nr. 44/2018, beim Landesschulrat eingerichteten
  Disziplinarkommissionen anhängig geworden sind, sind nach den vor dem Zeitpunkt des Inkrafttretens dieses Gesetzes in Geltung gestandenen
  Bestimmungen weiter zu führen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart Vorlauf (§ 16 Abs 7):** Der Tag der Einberufung und der Sitzungstag zählen als Abstand in Tagen. Unter acht Tagen ist die Einberufung
  nicht rechtzeitig (`nein`). Ob die Sitzung dann ungültig ist oder ein Beschluss nichtig, sagt das Gesetz nicht: das bleibt offen und ist nicht
  modelliert. Nachweis und Bekanntgabe der Beratungsgegenstände sind Eingaben.
* **Lesart Zwei Monate (§ 16 Abs 4):** „innerhalb von zwei Monaten nach der Wahl“ endet am Tag, der dem Wahltag zwei Monate später entspricht
  (`Datum.plusMonate`). Fällt er auf einen Tag, den der Monat nicht hat, gilt die Lesart des Datumsbausteins. Die Verschiebung auf einen Werktag
  ist nicht geregelt; fällt das Ende auf einen freien Tag, ist offen, ob es rückt.
* **Lesart Restzuständigkeit (§ 6a und § 6 Abs 1):** Was § 6a dem Schulleiter nicht zuweist, obliegt der Bildungsdirektion nach § 6 Abs 1. Das
  Gesetz nennt das nicht ausdrücklich; die Lesart folgt dem Aufbau der Vorschriften. Die Zuständigkeit gilt nur für Lehrpersonen, die an dieser
  Schule als Stammschule verwendet werden (Eingabe `anDerStammschule`).
* **Lesart Beschlussfähigkeit (§ 16 Abs 8):** Die Ausnahme sagt nur, wann ein oder zwei fehlende Vertreter die Beschlussfähigkeit nicht aufheben.
  Wer sonst fehlt (Vorsitz, Schulaufsicht), dafür gibt das Gesetz keine Regel: `offen`.

## Befunde

* **Beschlussfähigkeit: nie ein sicheres Nein.** `beschlussfaehigWertung` liefert nie `nein` (`beschlussfaehig_nie_nein`): das Gesetz nennt für das
  Fehlen anderer Mitglieder keine Folge. Die Einberufung ist dagegen bei weniger als acht Tagen geregelt `nein` (siehe Lesart Vorlauf).
* **Vier Vertreter, zwei fehlen: beschlussfähig, sofern der Rest da ist.** `beschlussfaehigWertung 4 2 false = .ja`; fehlt der Vorsitz oder die
  Schulaufsicht daneben, bleibt es `offen`. Fehlen drei Vertreter, sagt § 16 Abs 8 nichts: `offen`.
* **Bestellung nur bei Unbescholtenheit: notwendige Bedingung.** `bestellungNichtAusgeschlossenFestgestellt` ist `true` nur, wenn beide Bedingungen
  erfüllt sind. Das ist die notwendige Bedingung des § 16 Abs 6 („zu bestellen sind nur …“) und keine Bestätigung der Bestellung.
* **Zweimonatsfrist.** Ein Vorschlag bis zum Ende der zwei Monate bindet die Landesregierung, danach nicht. Fällt das Ende auf einen freien
  Tag, ist offen, ob es auf den nächsten Werktag rückt.
* **Schulleitung nur bis zu einem Tag und nur an der Stammschule.** `schulleiterZustaendigFestgestellt` ist bei Sonderurlaub, Pflegefreistellung und
  Fortbildung nur für einen Tag und nur bei Stammschule wahr; die Daten (lit d) kennen keine Grenze, wohl aber die Stammschule.
* **Altes Recht bleibt für Verfahren vor 2019.** `altesRechtWeiterFestgestellt` gilt nur, wenn beide Tatsachen vorliegen; das Gesetz nennt die
  Disziplinarkommissionen des Landesschulrats, nicht jede Kommission.

## Nicht modelliert

* **§ 1 Abs 1 und 2:** Geltungsbereich (Landeslehrer, Ruhe- und Versorgungsbezug, Landesvertragslehrer) und die Schulcluster-Leitung über § 14a LVG und
  § 26f LDG 1984. Die Verweise sind Eingaben eines späteren Moduls.
* **§ 2 lit a bis f:** Zuständigkeiten der Landesregierung (Stellenplan, Begutachtungskommission, Auswahl der Leitungsfunktionen, land- und
  forstwirtschaftliche Schulen). Das ist Organisation ohne Frist oder Zahl, die einen Tag betrifft.
* **§ 3, § 4, § 5, § 10, § 11, § 14, § 15:** entfallen (LGBl. Nr. 44/2018, 32/2014, 79/2013). Keine Geltung mehr.
* **§ 6 Abs 2:** Unterrichtung der Landesregierung über den Stellenplan; Gefahr der Überschreitung ohne Verzug (kein Zeitmaß).
* **§ 8 Abs 2 bis 5, § 9 Abs 2:** Zusammensetzung der Leistungsfeststellungskommissionen (Schulaufsicht, vier Lehrervertreter), Beiziehung für
  kroatische und ungarische Klassen. Die Zusammensetzung als Eingabe ist möglich, aber nicht als Regel modelliert.
* **§ 12 und § 13:** Disziplinarkommissionen (Zusammensetzung, Disziplinaranwalt; Ausnahmen von der Zuständigkeit nach § 80 Abs 1 und § 100 LDG 1984).
* **§ 16 Abs 1 bis 3:** entfallen (LGBl. Nr. 79/2013).
* **§ 16 Abs 9:** Entsendung eines Vertreters durch die Religionsgesellschaft bei Religionslehrern; das Gesetz verlangt dafür einen Vertreter, der
  durch das Los ausscheidet. Losverfahren nicht modelliert.
* **§ 17 Abs 1 bis 6, 8 und 9:** Außerkrafttreten des Gesetzes von 1986, Verweis auf das LDG 1984 (BGBl. I Nr. 112/2019), Inkrafttreten der
  Änderungsgesetze. Außer dem Übergang in Abs 7 keine Rechtsfolge für konkrete Fälle.

## Rechtsprechung

Keine Rechtssätze zu diesem Gesetz im RIS (Suche nach dem Titel bei Vwgh, Lvwg und Vfgh ohne Treffer, Stand 30. 12. 2026). Die Auslegung beruht
deshalb auf dem Wortlaut.

## Stellen

@key 10000393/p6a
@nicht-modelliert 10000393/p16/abs1: Abs 1 bis 3 entfallen (LGBl. Nr. 79/2013).
@key 10000393/p16/abs4
@key 10000393/p16/abs5
@key 10000393/p16/abs6
@key 10000393/p16/abs7
@key 10000393/p16/abs8
@nicht-modelliert 10000393/p16/abs9: Entsendung bei Religionslehrern und Losverfahren; nicht modelliert.
@nicht-modelliert 10000393/p17/abs1: Außerkrafttreten des Gesetzes von 1986; keine Rechtsfolge für heutige Fälle.
@nicht-modelliert 10000393/p17/abs2: Verweis auf das LDG 1984.
@nicht-modelliert 10000393/p17/abs3-6: Inkrafttreten der Änderungsgesetze.
@nicht-modelliert 10000393/p17/abs7/satz1: Inkrafttreten des § 13 Abs 2.
@key 10000393/p17/abs7/satz2-3
@nicht-modelliert 10000393/p17/abs8-9: Inkrafttreten der Änderungsgesetze.

-/

namespace AustrianLawLean.BgldLDHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der geprüften Fassung von § 16 (Index `LBG40028853`, seit 1. Jänner 2026). -/
def geltungsbeginnBgld : Datum := ⟨2026, 1, 1⟩

/-- § 16 Abs 8: Beschlussfähigkeit. Bei vier Lehrervertretern genügt es, dass ein oder zwei fehlen; bei zwei genügt es, dass einer fehlt. Wer sonst
    fehlt, dazu sagt Abs 8 nichts (Lesart): `offen`. Andere Größen: `offen`. -/
def beschlussfaehigWertung (vertreterZahl abwesendeVertreter : Nat) (andereAbwesend : Bool) : Wertung :=
  if (vertreterZahl = 4 && abwesendeVertreter ≤ 2) || (vertreterZahl = 2 && abwesendeVertreter ≤ 1) then
    (if andereAbwesend then .offen else .ja)
  else .offen

/-- Ausgewiesen: Vier Vertreter, zwei fehlen, der Rest da: beschlussfähig. -/
example : beschlussfaehigWertung 4 2 false = .ja := by decide

/-- Drei Vertreter fehlen: das Gesetz sagt nichts, `offen`. -/
example : beschlussfaehigWertung 4 3 false = .offen := by decide

/-- Auch wenn der Vorsitz fehlt, bleibt es nach dem Wortlaut ungeregelt: `offen`. -/
example : beschlussfaehigWertung 4 1 true = .offen := by decide

/-- Die Beschlussfähigkeit liefert nie ein sicheres „nein“: das Gesetz nennt für das Fehlen keine Folge. -/
theorem beschlussfaehig_nie_nein (n k : Nat) (b : Bool) : beschlussfaehigWertung n k b ≠ .nein := by
  unfold beschlussfaehigWertung
  repeat' split
  all_goals decide

/-- § 16 Abs 7: Einberufung „mindestens acht Tage vor einer Sitzung nachweislich unter Bekanntgabe der Beratungsgegenstände“. Abstand in Tagen ab
    dem Tag der Einberufung. Weniger als acht Tage: `nein` (die Rechtzeitigkeit ist geregelt). Acht Tage und mehr, aber ohne Nachweis oder ohne
    Beratungsgegenstände: `offen`. Ob eine nicht rechtzeitige Einberufung die Sitzung oder einen Beschluss trifft, sagt das Gesetz nicht. -/
def einberufungRechtzeitig (nachweislich mitBeratungsgegenstaenden : Bool) (einberufen sitzung : Datum) : Wertung :=
  if Datum.lt einberufen geltungsbeginnBgld then .offen
  else if !(Datum.le einberufen sitzung) then .offen
  else if Datum.toTag sitzung - Datum.toTag einberufen < 8 then .nein
  else if nachweislich && mitBeratungsgegenstaenden then .ja
  else .offen

/-- Ausgewiesen: Acht Tage Abstand, nachweislich, mit Beratungsgegenständen: rechtzeitig. -/
example : einberufungRechtzeitig true true ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ = .ja := by decide

/-- Sieben Tage Abstand: nicht rechtzeitig. -/
example : einberufungRechtzeitig true true ⟨2026, 3, 1⟩ ⟨2026, 3, 8⟩ = .nein := by decide

/-- Acht Tage, aber nicht nachweislich: `offen`. -/
example : einberufungRechtzeitig false true ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ = .offen := by decide

/-- Acht Tage, ohne Beratungsgegenstände: `offen`. -/
example : einberufungRechtzeitig true false ⟨2026, 3, 1⟩ ⟨2026, 3, 9⟩ = .offen := by decide

/-- Vor der geprüften Fassung: `offen`, auch bei zu kurzer Frist. -/
example : einberufungRechtzeitig true true ⟨2025, 3, 1⟩ ⟨2025, 3, 2⟩ = .offen := by decide

/-- § 16 Abs 4 Satz 2: Der Zentralausschuss hat zwei Monate nach der Landtagswahl Zeit für den Vorschlag. Lesart Zwei Monate: Ende ist der Tag, der dem
    Wahltag zwei Monate später entspricht (`Datum.plusMonate wahl 2`). Fällt er auf einen freien Tag, ist offen, ob er nach § 33 Abs 2 AVG auf den
    nächsten Werktag rückt (`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`). Ein Vorschlag bis zum Ende bindet die Landesregierung
    (`ja`), danach nicht (`nein`); ohne Vorschlag ist die Landesregierung nach dem Ende nicht gebunden (`nein`), vorher `offen`. -/
def bindungAnVorschlag (wahl : Datum) (vorschlag : Option Datum) (stichtag : Datum) : Wertung :=
  let ende := Datum.plusMonate wahl 2
  if Datum.lt wahl geltungsbeginnBgld then .offen
  else
    match vorschlag with
    | some d =>
      if Datum.lt d wahl then .offen
      else Fristende.rechtzeitigMitOderOhneVerschiebung ende d
    | none =>
      match Fristende.rechtzeitigMitOderOhneVerschiebung ende stichtag with
      | .nein => .nein
      | _ => .offen

/-- Ausgewiesen: Vorschlag am letzten Tag der Frist (Dienstag, 15. Mai 2029) bindet, am Tag darauf nicht mehr. -/
example : bindungAnVorschlag ⟨2029, 3, 15⟩ (some ⟨2029, 5, 15⟩) ⟨2029, 6, 1⟩ = .ja ∧
    bindungAnVorschlag ⟨2029, 3, 15⟩ (some ⟨2029, 5, 16⟩) ⟨2029, 6, 1⟩ = .nein := by decide +kernel

/-- Kein Vorschlag: am letzten Tag noch `offen`, danach nicht gebunden. -/
example : bindungAnVorschlag ⟨2029, 3, 15⟩ none ⟨2029, 5, 15⟩ = .offen ∧
    bindungAnVorschlag ⟨2029, 3, 15⟩ none ⟨2029, 5, 16⟩ = .nein := by decide +kernel

/-- Ende am Feiertag (Fronleichnam, 31. Mai 2029): bis dahin `ja`, am Freitag offen, ob die Frist verschoben ist, am Samstag nein. -/
example : bindungAnVorschlag ⟨2029, 3, 31⟩ (some ⟨2029, 5, 31⟩) ⟨2029, 7, 1⟩ = .ja ∧
    bindungAnVorschlag ⟨2029, 3, 31⟩ (some ⟨2029, 6, 1⟩) ⟨2029, 7, 1⟩ = .offen ∧
    bindungAnVorschlag ⟨2029, 3, 31⟩ (some ⟨2029, 6, 2⟩) ⟨2029, 7, 1⟩ = .nein := by decide +kernel

/-- Ein Vorschlag von vor der Wahl ist keiner „nach der Wahl“: `offen`. -/
example : bindungAnVorschlag ⟨2029, 3, 15⟩ (some ⟨2029, 3, 1⟩) ⟨2029, 6, 1⟩ = .offen := by decide +kernel

/-- Vor der geprüften Fassung (1. Jänner 2026): `offen`, ab diesem Tag gerechnet. -/
example : bindungAnVorschlag ⟨2025, 12, 31⟩ none ⟨2026, 12, 1⟩ = .offen ∧
    bindungAnVorschlag ⟨2026, 1, 1⟩ none ⟨2026, 12, 1⟩ = .nein := by decide +kernel

/-- § 16 Abs 6: notwendige Bedingung für die Bestellung. `true` heißt nur, dass sie nicht entgegensteht. -/
def bestellungNichtAusgeschlossenFestgestellt (unbescholten verfahrenAnhaengig : Bool) : Bool :=
  unbescholten && !verfahrenAnhaengig

example : bestellungNichtAusgeschlossenFestgestellt true false = true := rfl

example : bestellungNichtAusgeschlossenFestgestellt true true = false := rfl

/-- § 16 Abs 5: Das Ersatzmitglied tritt ein, wenn ein Mitglied ausscheidet, verhindert ist oder das Verfahren das Mitglied selbst betrifft. -/
def ersatzmitgliedTrittEinFestgestellt (ausgeschieden verhindert selbstBetroffen : Bool) : Bool :=
  ausgeschieden || verhindert || selbstBetroffen

example : ersatzmitgliedTrittEinFestgestellt false false true = true := rfl

example : ersatzmitgliedTrittEinFestgestellt false false false = false := rfl

/-- Art der Maßnahme nach § 6a. -/
inductive SchulleiterMassnahme where
  | sonderKarenz
  | pflegefreistellung
  | fortbildung
  | daten
  deriving DecidableEq, Repr

/-- § 6a: Die Zuständigkeit der Schulleitung gilt nur „hinsichtlich der an der Schule als Stammschule verwendeten Lehrpersonen“ (Eingabe
    `anDerStammschule`). Sonderurlaub, Pflegefreistellung und Fortbildung bis zu einem Tag; die Daten (lit d) ohne Zeitgrenze. Ist die Dauer größer,
    gilt die Restzuständigkeit der Bildungsdirektion (§ 6 Abs 1, Lesart). -/
def schulleiterZustaendigFestgestellt (m : SchulleiterMassnahme) (tage : Nat) (anDerStammschule : Bool) : Bool :=
  anDerStammschule &&
    match m with
    | .daten => true
    | _ => decide (tage ≤ 1)

example : schulleiterZustaendigFestgestellt .pflegefreistellung 1 true = true := rfl

example : schulleiterZustaendigFestgestellt .sonderKarenz 2 true = false := rfl

example : schulleiterZustaendigFestgestellt .daten 30 true = true := rfl

/-- Lehrperson einer anderen Stammschule: die Schulleitung ist nicht zuständig, auch bei einem Tag. -/
example : schulleiterZustaendigFestgestellt .fortbildung 1 false = false := rfl

/-- § 16 Abs 8 Satz 2 bis 4: einfache Mehrheit; der Vorsitz gibt seine Stimme zuletzt ab; bei Gleichstand entscheidet die Stimme des
    Vorsitzenden. Die Ja- und Nein-Stimmen sind Anzahlen einschließlich der Stimme des Vorsitzes; hat die Seite, auf der
    der Vorsitz gestimmt hat, keine Stimme, ist die Eingabe unmöglich: `offen`. -/
def beschlussBgld (ja nein : Nat) (vorsitzJa : Bool) : Wertung :=
  if (vorsitzJa && ja == 0) || (!vorsitzJa && nein == 0) then .offen
  else if nein < ja then .ja
  else if ja < nein then .nein
  else if vorsitzJa then .ja
  else .nein

/-- Gleichstand mit Vorsitz zugunsten: `ja`. -/
example : beschlussBgld 2 2 true = .ja := by decide

/-- Gleichstand mit Vorsitz dagegen: `nein`. -/
example : beschlussBgld 2 2 false = .nein := by decide

/-- Ausgewiesen: Bei Gleichstand folgt das Ergebnis der Vorsitzstimme. -/
theorem beschluss_gleich_vorsitz (n : Nat) (v : Bool) (h : 0 < n) :
    beschlussBgld n n v = if v then .ja else .nein := by
  unfold beschlussBgld
  have hn : n ≠ 0 := by omega
  cases v <;> simp [hn]

/-- Ohne Stimme kein Beschluss. -/
example : beschlussBgld 0 0 true = .offen ∧ beschlussBgld 0 0 false = .offen ∧ beschlussBgld 0 3 true = .offen ∧
    beschlussBgld 3 0 false = .offen ∧ beschlussBgld 1 0 true = .ja ∧ beschlussBgld 0 1 false = .nein := by decide

/-- § 17 Abs 7 Satz 2: Das alte Recht bleibt für Verfahren vor dem Inkrafttreten bei den Landesschulrat-Disziplinarkommissionen. Beide Tatsachen sind
    Eingaben; ohne sie greift die Regel nicht. -/
def altesRechtWeiterFestgestellt (anhaengigVorInkrafttreten beimLandesschulrat : Bool) : Bool :=
  anhaengigVorInkrafttreten && beimLandesschulrat

example : altesRechtWeiterFestgestellt true true = true := rfl

example : altesRechtWeiterFestgestellt true false = false := rfl

/-- Grenzen: andere Kommissionsgrößen, Tag des Geltungsbeginns, Sitzung am Tag der Einberufung, Abstimmung mit Mehrheit. -/
example : beschlussfaehigWertung 3 1 false = .offen ∧ beschlussfaehigWertung 1 1 false = .offen ∧
    beschlussfaehigWertung 2 2 false = .offen ∧ beschlussfaehigWertung 4 3 false = .offen ∧
    beschlussfaehigWertung 2 1 false = .ja ∧ beschlussfaehigWertung 4 2 false = .ja ∧
    einberufungRechtzeitig true true ⟨2026, 1, 1⟩ ⟨2026, 1, 20⟩ = .ja ∧
    einberufungRechtzeitig true true ⟨2026, 2, 1⟩ ⟨2026, 2, 1⟩ = .nein ∧
    einberufungRechtzeitig true true ⟨2026, 2, 2⟩ ⟨2026, 2, 1⟩ = .offen ∧
    bindungAnVorschlag ⟨2026, 3, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 3, 1⟩ = .ja ∧
    ersatzmitgliedTrittEinFestgestellt true false false = true ∧
    beschlussBgld 3 1 false = .ja ∧ beschlussBgld 1 3 true = .nein := by decide +kernel

end AustrianLawLean.BgldLDHG
