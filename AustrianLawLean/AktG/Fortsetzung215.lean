import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.AktG.Inkrafttreten262
import AustrianLawLean.AktG.Kapitalerhoehung149

/-!
# Aktiengesellschaft: Fortsetzung einer aufgelösten Gesellschaft (§ 215 AktG)

Eine aufgelöste Gesellschaft kann unter Umständen wieder werbend werden (**Fortsetzung**): solange noch nichts an die Aktionäre verteilt wurde, mit drei Vierteln des vertretenen
Grundkapitals. Wirkung hat der Beschluss erst mit der Eintragung. Jede Funktion bekommt den Tag, für den sie antworten soll; vor dem 1. August 2010 ist die Antwort `none`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 215 (`NOR40119930`), seit 1. August 2010. Die Vorfassung (1. Juli bis 31. Juli 2010, mit Konkurs, Zwangsausgleich und den §§ 157, 166, 167 Insolvenzordnung) wird nicht gerechnet.

Übergang (§ 262 Abs 21 Satz 2 AktG): § 215 Abs 2 in der gelesenen Fassung gilt, wenn das Insolvenzverfahren nach dem 30. Juni 2010 eröffnet oder wieder aufgenommen wurde. Für ein älteres
Verfahren ist die Antwort `none`.

Zitate:
* **§ 215 AktG:**
  * § 215 Abs 1 Satz 1 AktG: „Ist eine Aktiengesellschaft durch Zeitablauf oder durch Beschluß der Hauptversammlung aufgelöst worden, so kann die Hauptversammlung, solange noch nicht mit der Verteilung des Vermögens unter die Aktionäre begonnen ist, die Fortsetzung der Gesellschaft beschließen.“
  * § 215 Abs 1 Satz 2 AktG: „Der Beschluß bedarf einer Mehrheit, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt; die Satzung kann diese Mehrheit durch eine größere Kapitalmehrheit ersetzen und noch andere Erfordernisse aufstellen.“
  * § 215 Abs 2 AktG: „Gleiches gilt, wenn die Gesellschaft durch die Eröffnung des Konkursverfahrens aufgelöst, das Konkursverfahren aber durch Bestätigung eines Sanierungsplans (§ 152 IO) oder mit Einverständnis der Gläubiger (§ 123b IO) aufgehoben worden ist.“
  * § 215 Abs 3 AktG: „Die Abwickler haben die Fortsetzung der Gesellschaft zur Eintragung in das Firmenbuch anzumelden; sie haben bei der Anmeldung nachzuweisen, daß noch nicht mit der Verteilung des Vermögens der Gesellschaft unter die Aktionäre begonnen worden ist.“
  * § 215 Abs 4 AktG: „Der Fortsetzungsbeschluß hat keine Wirkung, bevor er in das Firmenbuch des Sitzes der Gesellschaft eingetragen worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`: Rechtssätze ‚AktG §215‘ zwei, beide gelesen; Suche ‚Fortsetzung UND aufgelöste UND Gesellschaft UND Aktiengesellschaft‘ kein Rechtssatz, acht Entscheidungstexte, davon 6Ob178/14s in Auszügen gelesen.

* **OGH RS0112036** (6Ob330/98t, `ECLI:AT:OGH0002:1999:RS0112036`, zu § 215 AktG und § 2 ALöschG, mehrere Entscheidungen bis 2023): »Bei einer gemäß § 2 ALöschG im Firmenbuch wegen Vermögenslosigkeit gelöschten Gesellschaft GmbH können die Gesellschafter, wenn sich nachträglich Vermögen der Gesellschaft herausstellt, keinen die Auflösung der Gesellschaft beseitigenden Fortsetzungsbeschluß fassen.«
  Zur GmbH; für die AG eine Analogie (`fortsetzbar215`, gelöscht).
* **OGH RS0120497** (6Ob216/05s, `ECLI:AT:OGH0002:2006:RS0120497`): »Nach der Löschung einer Gesellschaft im Firmenbuch kann eine Fortsetzung der Gesellschaft auch nicht mehr im Zuge einer Nachtragsliquidation erfolgen, sei es, weil die Löschung nach Verteilung des Überschusses aus dem Gesellschaftsvermögen an die Gläubiger erfolgte, sei es, dass die Gesellschaft gelöscht wurde, weil überhaupt nichts zu verteilen war.«
  Gerechnet als Ausschluss nach der Löschung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Andere Auflösungsgründe:** § 215 nennt Zeitablauf, Beschluss der Hauptversammlung und zwei Aufhebungsgründe des Konkursverfahrens. Zu den anderen Gründen (§ 203 Abs 1 Z 4, Abs 2) und zu anderen Aufhebungsgründen sagt er nichts; hier ist das Ergebnis `offen`, nicht ‚verboten‘.

## Befunde

* **Fortsetzen darf man nur, solange noch nicht verteilt wird und die Gesellschaft nicht gelöscht ist (`fortsetzbar215_beispiele`).**
* **Nach Insolvenz nur bei bestätigtem Sanierungsplan oder mit Einverständnis der Gläubiger (`fortsetzbar215_insolvenz`):** andere Fälle sind offen.
* **Drei Viertel des bei der Abstimmung vertretenen Grundkapitals und die einfache Stimmenmehrheit; die Satzung kann nur mehr verlangen (`beschluss215_mehrheit`).**
* **Der Beschluss wirkt erst mit der Eintragung (`wirkung215_beispiele`).**

**Annahmen:** (1) Kodierung: `besteht` = Befugnis, `ausgeschlossen` = eine Schranke greift, `nichtGeregelt` = die notwendige Bedingung ist erfüllt und der Text sagt nicht mehr, `offen` = nicht geregelt oder unbekannt.
(2) Der Sitz und die Zuständigkeit des Firmenbuchs werden nicht geprüft.

**Stimmenmehrheit:** Die neben der Kapitalmehrheit nötige einfache Stimmenmehrheit (§ 121 Abs 2 AktG) ist die Eingabe `stimmenmehrheit`. Eine Klausel mit Nenner null gibt keine Antwort (ein Zähler null zählt als kleinere Klausel), eine über eins `offen`.

## Nicht modelliert

* Die Auflösungsgründe (§ 203) und die Folgen der Fortsetzung für die Abwickler.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 215 AktG, OGH RS0112036, RS0120497 | `fortsetzbar215_beispiele`, `beschluss215_mehrheit`, `wirkung215_beispiele`

namespace AustrianLawLean.AktG.Fortsetzung215

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)

/-- Erster Tag der gelesenen Fassung. -/
def ab215 : Datum := ⟨2010, 8, 1⟩

/-- Wie das Konkursverfahren aufgehoben wurde. -/
inductive Aufhebung215 where
  /-- Bestätigung eines Sanierungsplans (§ 152 IO). -/
  | sanierungsplan
  /-- Mit Einverständnis der Gläubiger (§ 123b IO). -/
  | einverstaendnis
  /-- Anders (oder nicht aufgehoben). -/
  | andere
  deriving DecidableEq, Repr

/-- Wodurch die Gesellschaft aufgelöst wurde. -/
inductive Grund215 where
  /-- Zeitablauf. -/
  | zeitablauf
  /-- Beschluss der Hauptversammlung. -/
  | hauptversammlung
  /-- Eröffnung des Konkursverfahrens am Tag `eroeffnet` (oder Wiederaufnahme, § 158 Abs 2 IO). -/
  | konkurs (eroeffnet : Datum) (a : Aufhebung215)
  /-- Ein anderer Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- **§ 262 Abs 21 Satz 2:** Gilt noch die alte Fassung des § 215 Abs 2? Bei einem Konkurs, wenn das Verfahren nicht nach dem 30. Juni 2010 eröffnet oder
    wiederaufgenommen wurde (`Inkrafttreten262.anwendbarNach262 .abs21Satz2`). -/
def altesInsolvenzrecht215 : Grund215 → Bool
  | .konkurs e _ => decide (Inkrafttreten262.anwendbarNach262 .abs21Satz2 e ≠ .besteht)
  | _ => false

/-- **§ 215 Abs 1 Satz 1 und Abs 2:** Kann die Hauptversammlung die Fortsetzung beschließen? Nach der Löschung `ausgeschlossen` (OGH RS0120497). Für die genannten Gründe: bis mit der
    Verteilung begonnen ist `besteht`, danach `ausgeschlossen`. Für andere Gründe und andere Aufhebungen des Konkursverfahrens `offen`: § 215 sagt nichts. Ein bis 30. Juni 2010
    eröffnetes Insolvenzverfahren: `none` (§ 262 Abs 21 Satz 2, alte Fassung).
    * @key 10002070/p215/abs1/satz1
    * @key 10002070/p215/abs2 -/
def fortsetzbar215 (tag : Datum) (g : Grund215) (verteilungBegonnen geloescht : Bool) : Option Ausgang :=
  if altesInsolvenzrecht215 g then none
  else giltAb ab215 tag (
    if geloescht then .ausgeschlossen
    else match g with
      | .zeitablauf | .hauptversammlung | .konkurs _ .sanierungsplan | .konkurs _ .einverstaendnis =>
        if verteilungBegonnen then .ausgeschlossen else .besteht
      | .konkurs _ .andere | .andererGrund => .offen)

/-- Eine Mehrheit als Bruch des vertretenen Grundkapitals, wie die Satzung sie verlangt. -/
structure Quote215 where
  zaehler : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- Ist die Mehrheit von mindestens drei Vierteln erreicht, und bei größerer Satzungsmehrheit auch diese? Eine kleinere Satzungsmehrheit ändert nichts; Nenner null oder mehr Ja-Kapital als vertretenes: `none`; eine Quote über eins: `offen`. Gerechnet mit
    `Kapitalerhoehung149.kapitalErreicht` und `nurGroesser`. -/
def mehrheitErreicht215 (ja vertreten : Nat) (satzung : Option Quote215) : Option Wertung :=
  AktG.Kapitalerhoehung149.kapitalErreicht (AktG.Kapitalerhoehung149.nurGroesser
    (match satzung with
      | none => .gesetzlich
      | some q => .bruch q.zaehler q.nenner)) ja vertreten

/-- **§ 215 Abs 1 Satz 2:** Der Fortsetzungsbeschluss bedarf drei Vierteln des vertretenen Grundkapitals; die Satzung kann eine größere Mehrheit und weitere Erfordernisse verlangen.
    Daneben die einfache Mehrheit der abgegebenen Stimmen (§ 121 Abs 2): `stimmenmehrheit`. Notwendige Bedingungen: verfehlt `ausgeschlossen`, erfüllt ‚nicht geregelt‘. Mehr Ja-Kapital als vertretenes: `none`.
    * @key 10002070/p215/abs1/satz2 -/
def fortsetzungsBeschluss215 (tag : Datum) (ja vertreten : Nat) (satzung : Option Quote215) (stimmenmehrheit weitereErfordernisseErfuellt : Wertung) : Option Ausgang :=
  (mehrheitErreicht215 ja vertreten satzung).bind fun kapital =>
    giltAb ab215 tag (notwendigeBedingung (Wertung.und (Wertung.und kapital stimmenmehrheit) weitereErfordernisseErfuellt))

/-- Was bei der Anmeldung der Fortsetzung fehlen kann. -/
inductive Mangel215 where
  /-- Die Fortsetzung wurde nicht angemeldet. -/
  | nichtAngemeldet
  /-- Der Nachweis, dass mit der Verteilung nicht begonnen wurde, fehlt. -/
  | nachweisFehlt
  deriving DecidableEq, Repr

/-- **§ 215 Abs 3:** Was fehlt nach dem Fortsetzungsbeschluss? Ohne Beschluss nichts.
    * @key 10002070/p215/abs3 -/
def maengelAnmeldung215 (tag : Datum) (beschlossen angemeldet nachweisBeigefuegt : Bool) : Option (List Mangel215) :=
  giltAb ab215 tag (
    if !beschlossen then []
    else if !angemeldet then [.nichtAngemeldet]
    else if !nachweisBeigefuegt then [.nachweisFehlt] else [])

/-- **§ 215 Abs 4:** Wirkt der Fortsetzungsbeschluss am Tag `tag`? Vor der Eintragung ins Firmenbuch des Sitzes `ausgeschlossen` (‚hat keine Wirkung‘); ab der Eintragung sagt der
    Absatz nichts weiter.
    * @key 10002070/p215/abs4 -/
def wirkung215 (tag : Datum) (eingetragen : Option Datum) : Option Ausgang :=
  giltAb ab215 tag (match eingetragen with
    | none => .ausgeschlossen
    | some e => if Datum.lt tag e then .ausgeschlossen else .nichtGeregelt)

/-! ## Sätze -/

/-- **§ 215 Abs 1 Satz 1:** Zeitablauf und Beschluss: fortsetzbar bis zur Verteilung; nach der Löschung nie; vor dem 1. August 2010 keine Antwort. -/
theorem fortsetzbar215_beispiele :
    fortsetzbar215 ⟨2026, 12, 24⟩ .zeitablauf false false = some .besteht ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ .hauptversammlung false false = some .besteht ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ .hauptversammlung true false = some .ausgeschlossen ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ .hauptversammlung false true = some .ausgeschlossen ∧
    fortsetzbar215 ⟨2010, 8, 1⟩ .zeitablauf false false = some .besteht ∧
    fortsetzbar215 ⟨2010, 7, 31⟩ .zeitablauf false false = none := by decide

/-- **§ 215 Abs 2:** Nach der Insolvenz nur bei Sanierungsplan oder Einverständnis; andere Gründe sind offen. -/
theorem fortsetzbar215_insolvenz :
    fortsetzbar215 ⟨2026, 12, 24⟩ (.konkurs ⟨2010, 6, 30⟩ .sanierungsplan) false false = none ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ (.konkurs ⟨2010, 7, 1⟩ .sanierungsplan) false false = some .besteht ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ (.konkurs ⟨2020, 1, 1⟩ .sanierungsplan) false false = some .besteht ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ (.konkurs ⟨2020, 1, 1⟩ .einverstaendnis) false false = some .besteht ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ (.konkurs ⟨2020, 1, 1⟩ .sanierungsplan) true false = some .ausgeschlossen ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ (.konkurs ⟨2020, 1, 1⟩ .andere) false false = some .offen ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ .andererGrund false false = some .offen ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ .andererGrund true false = some .offen ∧
    fortsetzbar215 ⟨2026, 12, 24⟩ .andererGrund false true = some .ausgeschlossen := by decide

/-- **§ 215 Abs 1 Satz 2:** Genau drei Viertel genügen; knapp darunter nicht; die Satzung kann 80 Prozent verlangen; eine Satzungsmehrheit von 50 Prozent ändert nichts. -/
theorem beschluss215_mehrheit :
    fortsetzungsBeschluss215 ⟨2010, 7, 31⟩ 1 1 none .ja .ja = none ∧ maengelAnmeldung215 ⟨2010, 7, 31⟩ true true true = none ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 1 1 none .ja .ja = some .nichtGeregelt ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 75 100 none .ja .ja = some .nichtGeregelt ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 74 100 none .ja .ja = some .ausgeschlossen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 79 100 (some ⟨4, 5⟩) .ja .ja = some .ausgeschlossen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 80 100 (some ⟨4, 5⟩) .ja .ja = some .nichtGeregelt ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 60 100 (some ⟨1, 2⟩) .ja .ja = some .ausgeschlossen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 100 100 none .ja .nein = some .ausgeschlossen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 100 100 none .ja .offen = some .offen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 0 0 none .ja .ja = some .ausgeschlossen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 101 100 none .ja .ja = none ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 100 100 none .nein .ja = some .ausgeschlossen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 100 100 none .offen .ja = some .offen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 100 100 (some ⟨5, 4⟩) .ja .ja = some .offen ∧
    fortsetzungsBeschluss215 ⟨2026, 12, 24⟩ 100 100 (some ⟨1, 0⟩) .ja .ja = none := by decide

/-- **§ 215 Abs 3 und 4:** Die Anmeldung braucht den Nachweis; wirksam ist der Beschluss ab dem Tag der Eintragung. -/
theorem wirkung215_beispiele :
    maengelAnmeldung215 ⟨2026, 12, 24⟩ true false false = some [.nichtAngemeldet] ∧
    maengelAnmeldung215 ⟨2026, 12, 24⟩ true true false = some [.nachweisFehlt] ∧
    maengelAnmeldung215 ⟨2026, 12, 24⟩ true true true = some [] ∧ maengelAnmeldung215 ⟨2026, 12, 24⟩ false false false = some [] ∧
    wirkung215 ⟨2026, 3, 9⟩ (some ⟨2026, 3, 10⟩) = some .ausgeschlossen ∧
    wirkung215 ⟨2026, 3, 10⟩ (some ⟨2026, 3, 10⟩) = some .nichtGeregelt ∧
    wirkung215 ⟨2026, 3, 11⟩ (some ⟨2026, 3, 10⟩) = some .nichtGeregelt ∧
    wirkung215 ⟨2026, 3, 10⟩ none = some .ausgeschlossen ∧ wirkung215 ⟨2010, 7, 31⟩ none = none := by decide

end AustrianLawLean.AktG.Fortsetzung215
