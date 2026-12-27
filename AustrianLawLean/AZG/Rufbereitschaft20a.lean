import AustrianLawLean.ARG.SchichtUndErsatzruhe5
import AustrianLawLean.AZG.Ruhezeiten
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Rufbereitschaft und Reisezeit (§§ 20a, 20b AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 20a (`NOR40206207`), § 20b
(`NOR40206208`). § 20a Abs 2 gilt in dieser Fassung ab 1. September 2018 (§ 34 Abs 37); vorher antwortet `unterbrechungZulaessig` mit
`offen`. Die übrigen Funktionen rechnen die geltende Fassung. Rufbereitschaft nach § 19a (Ärzte, Ruferreichbarkeit) steht nicht hier;
die Ersatzruhe steht in `ARG.SchichtUndErsatzruhe5`, ebenso die Grenze des § 6a ARG (zwei wöchentliche Ruhezeiten im Monat), die
`vereinbarungZulaessig` mitprüft.

Zitate:
* **§ 20a AZG:**
  * § 20a Abs 1 Satz 1: „Rufbereitschaft außerhalb der Arbeitszeit darf nur an zehn Tagen pro Monat vereinbart werden.“
  * § 20a Abs 1 Satz 2: „Der Kollektivvertrag kann zulassen, daß Rufbereitschaft innerhalb eines Zeitraumes von drei Monaten an 30 Tagen vereinbart werden kann.“
  * § 20a Abs 2 Satz 1: „Leistet eine Arbeitnehmerin bzw. ein Arbeitnehmer während der Rufbereitschaft Arbeiten, kann die tägliche Ruhezeit unterbrochen werden, wenn innerhalb von zwei Wochen eine andere tägliche Ruhezeit um vier Stunden verlängert wird.“
  * § 20a Abs 2 Satz 2: „Ein Teil der Ruhezeit muss mindestens acht Stunden betragen.“
* **§ 20b AZG:**
  * § 20b Abs 1: „Reisezeit im Sinne der Abs. 2 bis 5 liegt vor, wenn der Arbeitnehmer über Auftrag des Arbeitgebers vorübergehend seinen Dienstort (Arbeitsstätte) verläßt, um an anderen Orten seine Arbeitsleistung zu erbringen, sofern der Arbeitnehmer während der Reisebewegung keine Arbeitsleistung zu erbringen hat.“
  * § 20b Abs 2: „Durch Reisezeiten können die Höchstgrenzen der Arbeitszeit überschritten werden.“
  * § 20b Abs 3 Satz 1: „Bestehen während der Reisezeit ausreichende Erholungsmöglichkeiten, kann die tägliche Ruhezeit verkürzt werden.“
  * § 20b Abs 3 Satz 2: „Durch Kollektivvertrag kann festgelegt werden, in welchen Fällen ausreichende Erholungsmöglichkeiten bestehen.“
  * § 20b Abs 4 Satz 1: „Bestehen während der Reisezeit keine ausreichenden Erholungsmöglichkeiten, kann die tägliche Ruhezeit durch Kollektivvertrag höchstens auf acht Stunden verkürzt werden.“
  * § 20b Abs 4 Satz 2: „Ergibt sich dabei am nächsten Arbeitstag ein späterer Arbeitsbeginn als in der Vereinbarung gemäß § 19c Abs. 1 vorgesehen, ist die Zeit zwischen dem vorgesehenen und dem tatsächlichen Beginn auf die Arbeitszeit anzurechnen.“
  * § 20b Abs 5 Satz 1: „Verkürzungen der täglichen Ruhezeit nach Abs. 3 und 4 sind nur zweimal pro Kalenderwoche zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: Justiz unter der Norm ‚AZG §20a‘ (1 Treffer) und ‚AZG §20b‘ (1 Treffer), in den Rechtssätzen zu
‚Rufbereitschaft AZG‘ (12 Treffer, nicht alle gelesen) und ‚Reisezeit Dienstreise Arbeitszeit‘ (1 Treffer); VwGH in den Rechtssätzen
zu ‚Rufbereitschaft AZG‘ (18 Treffer, nicht alle gelesen). Gelesen und eingeordnet:

* **RS0105250** (`ECLI:AT:OGH0002:2005:RS0105250`): »Die Vereinbarung eines höheren als nach § 20a AZG zulässigen Ausmaßes ist
  unwirksam.« (zu Abs 1 und 2: `vereinbarungZulaessig`)
* **RS0051403** (`ECLI:AT:OGH0002:1991:RS0051403`): »Rufbereitschaft besteht darin, dass der Arbeitnehmer für den Arbeitgeber lediglich
  erreichbar sein muss. Hiebei kann der Arbeitnehmer seinen Aufenthaltsort selbst wählen und über die Verwendung solcher Zeiten im
  wesentlichen frei entscheiden, wogegen er bei Arbeitsbereitschaft im Sinne des § 5 AZG sich an einer vom Arbeitgeber bestimmten
  Stelle zur jederzeitigen Verfügung des Arbeitgebers zu halten hat.« (`blosseRufbereitschaft`)
* **RS0021691** (`ECLI:AT:OGH0002:1991:RS0021691`): »Da die bloße Rufbereitschaft nicht als Arbeitszeit zu werten ist, kann die dafür
  gewährte Vergütung nicht als Mehrarbeitsvergütung im Sinne der Entlohnung zusätzlicher Arbeitsleistung qualifiziert werden.«
* **RS0051408** (`ECLI:AT:OGH0002:1988:RS0051408`): »Bereitschaftsdienste, die außerhalb der normalen Arbeitszeit geleistet werden, sind
  Überstunden minderer Art. Für die Geltendmachung von Überstunden getroffene Verfallsbestimmung sind auch auf derartige
  Bereitschaftsdienste anzuwenden.« (nicht Rufbereitschaft; zum Entgelt, hier nicht gerechnet)
* **RS0021607** (`ECLI:AT:OGH0002:1984:RS0021607`): »Dienstreisen sind grundsätzlich Arbeitsleistungen, weil der hiefür benötigte
  Zeitraum (das ist die Zeit bis zur Ankunft an dem Ort, an dem die auswärtige Tätigkeit verrichtet werden soll, und auf der Rückreise
  von dort verbrachten Zeit) prinzipiell Arbeitszeit darstellt.«
* **OGH 9ObA34/10f** (`ECLI:AT:OGH0002:2010:009OBA00034.10F.0526.000`, 26. Mai 2010): Das angeordnete Lenken eines Pkw ist
  Arbeitsleistung, keine Reisezeit im Sinn des § 20b Abs 1; die passive Reisezeit ist Arbeitszeit, für sie kann ein geringeres Entgelt
  vereinbart werden. (`reisezeitLiegtVor`)
* **OGH 9ObA8/18v** (`ECLI:AT:OGH0002:2018:009OBA00008.18V.0724.000`, 24. Juli 2018): Wer keinen festen Arbeitsplatz hat, verlässt
  auf der Fahrt von zu Hause zum ersten Kunden den Dienstort nicht ‚vorübergehend‘; § 20b ist dafür nicht anzuwenden, die Fahrt ist
  Arbeitszeit (im Anschluss an EuGH C-266/14).
* **VwGH 96/11/0260** (`ECLI:AT:VWGH:1998:1996110260.X02`): Rufbereitschaft ist durch die freie Wahl des Aufenthaltsorts
  gekennzeichnet (sinngemäß).
* **EuGH C-344/19** (`CELEX 62019CJ0344`): Rufbereitschaft ist in vollem Umfang Arbeitszeit, wenn ‚eine Gesamtbeurteilung aller
  Umstände des Einzelfalls‘ ergibt, dass die Einschränkungen die freie Gestaltung der Zeit ‚objektiv gesehen ganz erheblich
  beeinträchtigen‘.

## Spannungen

### Bloße Rufbereitschaft und EU-Arbeitszeitbegriff
**Art:** Unionsrecht
RS0021691 wertet die ‚bloße Rufbereitschaft‘ nicht als Arbeitszeit. Nach EuGH C-344/19 kommt es auf eine Gesamtbeurteilung an: Sind die
Einschränkungen ganz erheblich (etwa kurze Zeit bis zum Einsatzort, häufige Einsätze), ist die gesamte Zeit Arbeitszeit. Ob eine
österreichische Rufbereitschaft diese Schwelle erreicht, entscheidet der Einzelfall; `AZG.Rufbereitschaft20a.blosseRufbereitschaft`
antwortet dann `offen`.

### Reisezeit ohne Untergrenze der Ruhezeit
**Art:** Unionsrecht
§ 20b Abs 3 Satz 1 nennt bei ausreichenden Erholungsmöglichkeiten keine Untergrenze. Art 3 der Richtlinie 2003/88/EG verlangt
grundsätzlich elf Stunden je 24 Stunden. `AZG.Rufbereitschaft20a.reiseRuhezeitOk` antwortet unter acht Stunden deshalb `offen`; ob der
Richtlinie andere Ausnahmen genügen, wird nicht entschieden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 20b Abs 2: ‚Durch Reisezeiten können die Höchstgrenzen der Arbeitszeit überschritten werden.‘ Arbeitet man nach der Reise weiter und
  überschreitet erst damit die Grenze, sagt der Satz nicht, ob die Grenze durch die Reise oder durch die Arbeit überschritten ist;
  `AZG.Rufbereitschaft20a.tagMitReise` antwortet dann `offen`.

**Befunde:**

* Ohne Kollektivvertrag sind höchstens zehn Tage Rufbereitschaft im Monat erlaubt, mit Kollektivvertrag 30 Tage in drei Monaten, und
  nur in zwei wöchentlichen Ruhezeiten je Monat (`azg_ruf_vereinbarung`).
* Wird man in der Rufbereitschaft zur Arbeit gerufen, darf die Ruhezeit nur unterbrochen werden, wenn ein Teil mindestens acht
  Stunden dauert und binnen zwei Wochen eine andere Ruhezeit um vier Stunden länger wird (`azg_ruf_unterbrechung`).

**Annahmen:**

* ‚Pro Monat‘ ist der Kalendermonat. Ob ein ‚Zeitraum von drei Monaten‘ fest oder gleitend läuft und wo er beginnt, sagt der Text
  nicht: `nein` nur, wenn jede der drei Ausrichtungen fester Blöcke und damit auch das gleitende Fenster 30 Tage überschreitet; sonst
  bei Überschreitung im gleitenden Fenster `offen`.
* Gezählt werden Tage, an denen Rufbereitschaft vereinbart ist, nicht Dienste; ein Dienst über Mitternacht ist vom Aufrufer
  zuzuordnen.
* ‚Innerhalb von zwei Wochen‘: Der Ausgleich liegt nach dem Tag des Einsatzes und spätestens am 14. Tag danach (§ 902 Abs 2 ABGB);
  liegt er am Tag selbst oder davor, ist das Ergebnis `offen`. Ist der 14. Tag frei, ist bis zum nächsten Werktag `offen` (§ 903 ABGB,
  Art 5 EuFrÜb).
* Zeiten in Minuten.

## Nicht modelliert

* @nicht-modelliert p20b/abs3/satz2: Festlegung durch Kollektivvertrag, wann ausreichende Erholungsmöglichkeiten bestehen; hier Eingabe.
* @nicht-modelliert p20b/abs5/satz2: Anmerkung zur Aufhebung des Abs 6.
* Entgelt für Rufbereitschaft und Reisezeit (Kollektivvertrag, Vertrag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20a, 20b AZG, OGH RS0105250, RS0051403, RS0021607 | `azg_ruf_vereinbarung`, `azg_ruf_unterbrechung`, `azg_reise_ruhezeit`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Rufbereitschaft20a

open Grundlagen (Datum)
open Grundlagen.Fristende
open Grundlagen.Wertung (Wertung)

/-! ## § 20a Abs 1: Wie oft? -/

/-- Höchstsumme dreier aufeinanderfolgender Monate (gleitendes Fenster). -/
def dreiMonateHoechstens : List Nat → Nat
  | a :: b :: c :: r => max (a + b + c) (dreiMonateHoechstens (b :: c :: r))
  | l => l.sum

/-- Höchstsumme fester Dreimonatsblöcke, beginnend beim ersten Monat. -/
def bloeckeHoechstens : List Nat → Nat
  | a :: b :: c :: r => max (a + b + c) (bloeckeHoechstens r)
  | l => l.sum

/-- Wie `bloeckeHoechstens`, mit einem ersten Block von nur `versatz` Monaten (0, 1 oder 2). -/
def bloeckeAb (versatz : Nat) (monate : List Nat) : Nat :=
  max (monate.take versatz).sum (bloeckeHoechstens (monate.drop versatz))

/-- § 20a Abs 1 und § 6a ARG: Darf Rufbereitschaft außerhalb der Arbeitszeit so oft vereinbart werden? `monate`: je Kalendermonat die Zahl
    der Tage mit vereinbarter Rufbereitschaft, in Folge. `ruhezeiten`: die höchste Zahl der wöchentlichen Ruhezeiten eines dieser Monate,
    in denen sie vereinbart ist (§ 6a ARG: höchstens zwei). Höchstens zehn Tage je Monat (Satz 1); lässt der Kollektivvertrag es zu,
    dürfen es in drei Monaten 30 Tage sein (Satz 2). Mehr ist unwirksam (RS0105250).
    @key p20a/abs1/satz1
    @key p20a/abs1/satz2 -/
def vereinbarungZulaessig (monate : List Nat) (kvLaesstZu : Bool) (ruhezeiten : Nat) : Wertung :=
  if !ARG.SchichtUndErsatzruhe5.rufbereitschaftOk ruhezeiten then .nein
  else if monate.all (fun m => decide (m ≤ 10)) then .ja
  else if !kvLaesstZu then .nein
  else if dreiMonateHoechstens monate ≤ 30 then .ja
  else if 30 < bloeckeAb 0 monate && 30 < bloeckeAb 1 monate && 30 < bloeckeAb 2 monate then .nein
  else .offen

/-! ## § 20a Abs 2: Einsatz während der Rufbereitschaft -/

/-- Ab diesem Tag gilt § 20a Abs 2 in der geltenden Fassung. -/
def neuAb : Datum := ⟨2018, 9, 1⟩

/-- § 20a Abs 2: Darf die tägliche Ruhezeit durch den Einsatz unterbrochen werden? `teileMinuten`: die Teile der unterbrochenen Ruhezeit.
    Ein Teil muss mindestens acht Stunden dauern (Satz 2), und eine andere tägliche Ruhezeit innerhalb von zwei Wochen um vier Stunden
    länger werden (Satz 1). `ausgleichstag`: Tag der verlängerten Ruhezeit (`none`: keine), `verlaengerungMinuten`: um wie viel. Ist der
    14. Tag nach dem Einsatz frei, ist bis zum nächsten Werktag `offen` (Kalender `k`).
    @key p20a/abs2/satz1
    @key p20a/abs2/satz2 -/
def unterbrechungZulaessig (k : Fristkalender) (einsatz : Datum) (teileMinuten : List Nat) (ausgleichstag : Option Datum)
    (verlaengerungMinuten : Nat) : Wertung :=
  if Datum.lt einsatz neuAb then .offen
  else if !teileMinuten.any (fun m => decide (480 ≤ m)) then .nein
  else match ausgleichstag with
    | none => .nein
    | some t =>
      if verlaengerungMinuten < 240 then .nein
      else if !Datum.lt einsatz t then .offen
      else Grundlagen.MaterielleFrist.inFristVerschiebungOffen k (einsatz.plusTage 14) t

/-- Abgrenzung zur Arbeitsbereitschaft (RS0051403, EuGH C-344/19): Ist es bloße Rufbereitschaft, also nicht Arbeitszeit? Muss man sich an
    einem vom Arbeitgeber bestimmten Ort aufhalten, ist es keine. Sonst kommt es darauf an, ob die Einschränkungen die freie Zeit ganz
    erheblich beeinträchtigen; dann widersprechen sich österreichische und europäische Linie, die Antwort ist `offen`. -/
def blosseRufbereitschaft (ortFreiWaehlbar : Bool) (ganzErheblichEingeschraenkt : Wertung) : Wertung :=
  if !ortFreiWaehlbar then .nein
  else match ganzErheblichEingeschraenkt with
    | .nein => .ja
    | _ => .offen

/-! ## § 20b: Reisezeit -/

/-- § 20b Abs 1: Reisezeit: über Auftrag des Arbeitgebers den Dienstort vorübergehend verlassen, um anderswo zu arbeiten, ohne während der
    Fahrt arbeiten zu müssen. Wer angeordnet selbst fährt, arbeitet (OGH 9ObA34/10f).
    @key p20b/abs1 -/
def reisezeitLiegtVor (ueberAuftrag voruebergehendVerlassen andererArbeitsort arbeitWaehrendReise : Bool) : Bool :=
  ueberAuftrag && voruebergehendVerlassen && andererArbeitsort && !arbeitWaehrendReise

/-- Ergebnis eines Tages mit Reisezeit (Minuten). -/
structure Tag where
  arbeitszeit : Nat
  hoechstgrenzeVerletzt : Wertung
  deriving DecidableEq, Repr

/-- § 20b Abs 2: Die Höchstgrenzen dürfen durch Reisezeiten überschritten werden; die Reisezeit bleibt Arbeitszeit (RS0021607). Verletzt ist
    die Grenze, wenn schon die Arbeit ohne Reise darüber liegt. `arbeitNachReise`: Es wird auch nach der Reise noch gearbeitet; kommt man
    erst damit über die Grenze, ist offen, ob die Reise sie überschreitet (Wortlautfrage im Dateikopf).
    @key p20b/abs2 -/
def tagMitReise (arbeitOhneReise reise hoechstens : Nat) (arbeitNachReise : Bool) : Tag :=
  ⟨arbeitOhneReise + reise,
    if hoechstens < arbeitOhneReise then .ja
    else if arbeitNachReise && decide (hoechstens < arbeitOhneReise + reise) then .offen
    else .nein⟩

/-- § 20b Abs 3 und 4: Genügt die tägliche Ruhezeit (Minuten) nach einer Reise? Elf Stunden genügen immer (in jedem Zweig, § 12). Mit ausreichenden
    Erholungsmöglichkeiten darf verkürzt werden; unter acht Stunden ist das wegen Art 3 der Richtlinie `offen`. Ohne ausreichende
    Erholung nur durch Kollektivvertrag und höchstens auf acht Stunden; sonst entscheidet § 12 (`Ruhezeiten.taeglicheRuhezeit`).
    @key p20b/abs3/satz1
    @key p20b/abs4/satz1 -/
def reiseRuhezeitOk (ruheMinuten : Nat) (erholung : Wertung) (kvReise kvVerkuerzung kvWeitereMassnahmen : Bool) : Wertung :=
  let ohneErholung : Wertung :=
    if kvReise && decide (480 ≤ ruheMinuten) then .ja
    else match Ruhezeiten.taeglicheRuhezeit (ruheMinuten / 60) kvVerkuerzung kvWeitereMassnahmen with
      | .unzulaessig => .nein
      | _ => .ja
  match erholung with
  | .ja => if 480 ≤ ruheMinuten then .ja else .offen
  | .nein => ohneErholung
  | .offen => if ohneErholung = .ja then .ja else .offen

/-- § 20b Abs 5 Satz 1: Verkürzungen nach Abs 3 und 4 zusammen nur zweimal je Kalenderwoche.
    @key p20b/abs5/satz1 -/
def verkuerzungenOk (nachAbs3 nachAbs4 : Nat) : Bool := decide (nachAbs3 + nachAbs4 ≤ 2)

/-- § 20b Abs 4 Satz 2: Beginnt man wegen der verkürzten Ruhezeit am nächsten Arbeitstag später als nach § 19c Abs 1 vereinbart, zählt die
    Zeit dazwischen als Arbeitszeit. Beginnzeiten in Minuten nach Mitternacht.
    @key p20b/abs4/satz2 -/
def anzurechnendeMinuten (wegenVerkuerzungNachAbs4 : Bool) (vorgesehenerBeginn tatsaechlicherBeginn : Nat) : Nat :=
  if wegenVerkuerzungNachAbs4 then tatsaechlicherBeginn - vorgesehenerBeginn else 0

/-! ## Sätze -/

/-- Zehn Tage je Monat; mit Kollektivvertrag 30 in drei Monaten, unklare Ausrichtung offen; höchstens zwei wöchentliche Ruhezeiten. -/
theorem azg_ruf_vereinbarung :
    vereinbarungZulaessig [10, 10, 10] false 2 = .ja ∧ vereinbarungZulaessig [10] false 3 = .nein ∧
    vereinbarungZulaessig [30] true 3 = .nein ∧ vereinbarungZulaessig [11] false 2 = .nein ∧
    vereinbarungZulaessig [11, 9, 10] true 2 = .ja ∧ vereinbarungZulaessig [11, 10, 10] true 2 = .offen ∧
    vereinbarungZulaessig [30] true 2 = .ja ∧ vereinbarungZulaessig [31] true 2 = .nein ∧
    vereinbarungZulaessig [0, 15, 15] true 2 = .ja ∧ vereinbarungZulaessig [0, 1, 15, 15] true 2 = .offen ∧
    vereinbarungZulaessig [1, 15, 15] true 2 = .offen ∧ vereinbarungZulaessig [0, 15, 15, 1] true 2 = .offen ∧
    vereinbarungZulaessig [15, 15, 15] true 2 = .offen ∧ vereinbarungZulaessig [16, 16, 16] true 2 = .nein ∧
    vereinbarungZulaessig [31, 0, 0] true 2 = .nein ∧ vereinbarungZulaessig [0, 15, 15, 30] true 2 = .offen ∧
    vereinbarungZulaessig [] false 0 = .ja ∧
    vereinbarungZulaessig [15, 15, 0, 15, 15, 1] true 2 = .offen ∧ vereinbarungZulaessig [15, 15, 0, 15, 15, 0] true 2 = .ja := by
  decide +kernel

theorem dreiMonate_null_davor (l : List Nat) : dreiMonateHoechstens (0 :: l) = dreiMonateHoechstens l := by
  match l with
  | [] => rfl
  | [_] => simp [dreiMonateHoechstens]
  | [_, _] => simp [dreiMonateHoechstens]
  | a :: b :: c :: r => simp only [dreiMonateHoechstens]; omega

theorem dreiMonate_null_danach (l : List Nat) : dreiMonateHoechstens (l ++ [0]) = dreiMonateHoechstens l := by
  induction l using dreiMonateHoechstens.induct with
  | case1 a b c r ih => simp only [List.cons_append, dreiMonateHoechstens] at ih ⊢; rw [ih]
  | case2 l h =>
    match l, h with
    | [], _ => rfl
    | [_], _ => simp [dreiMonateHoechstens]
    | [_, _], _ => simp [dreiMonateHoechstens] <;> omega
    | a :: b :: c :: r, h => exact absurd rfl (h a b c r)

theorem bloecke_null_danach (l : List Nat) : bloeckeHoechstens (l ++ [0]) = bloeckeHoechstens l := by
  induction l using bloeckeHoechstens.induct with
  | case1 a b c r ih => simp only [List.cons_append, bloeckeHoechstens, ih]
  | case2 l h =>
    match l, h with
    | [], _ => rfl
    | [_], _ => simp [bloeckeHoechstens]
    | [_, _], _ => simp [bloeckeHoechstens] <;> omega
    | a :: b :: c :: r, h => exact absurd rfl (h a b c r)

/-- Ein leerer Monat davor verschiebt nur die drei Ausrichtungen gegeneinander. -/
theorem bloeckeAb_null_davor (l : List Nat) :
    bloeckeAb 0 (0 :: l) = bloeckeAb 2 l ∧ bloeckeAb 1 (0 :: l) = bloeckeAb 0 l ∧ bloeckeAb 2 (0 :: l) = bloeckeAb 1 l := by
  match l with
  | [] => decide
  | [a] => simp [bloeckeAb, bloeckeHoechstens]
  | a :: b :: r => simp [bloeckeAb, bloeckeHoechstens] <;> omega

theorem bloeckeAb_null_danach (l : List Nat) :
    bloeckeAb 0 (l ++ [0]) = bloeckeAb 0 l ∧ bloeckeAb 1 (l ++ [0]) = bloeckeAb 1 l ∧ bloeckeAb 2 (l ++ [0]) = bloeckeAb 2 l := by
  refine ⟨?_, ?_, ?_⟩
  · simp [bloeckeAb, bloecke_null_danach]
  · match l with
    | [] => decide
    | a :: r => simp [bloeckeAb, bloecke_null_danach]
  · match l with
    | [] => decide
    | [a] => simp [bloeckeAb, bloeckeHoechstens]
    | a :: b :: r => simp [bloeckeAb, bloecke_null_danach]

/-- Befund (§ 20a Abs 1): Ein leerer Monat am Anfang oder am Ende der Liste ändert das Ergebnis nie. -/
theorem azg_ruf_leere_monate (l : List Nat) (kv : Bool) (r : Nat) :
    vereinbarungZulaessig (0 :: l) kv r = vereinbarungZulaessig l kv r ∧
    vereinbarungZulaessig (l ++ [0]) kv r = vereinbarungZulaessig l kv r := by
  constructor
  · obtain ⟨h0, h1, h2⟩ := bloeckeAb_null_davor l
    unfold vereinbarungZulaessig
    rw [h0, h1, h2, dreiMonate_null_davor]
    have hr : ∀ a b c : Bool, (c && a && b) = (a && b && c) := by decide
    simp only [List.all_cons, Nat.zero_le, decide_true, Bool.true_and, hr]
  · obtain ⟨h0, h1, h2⟩ := bloeckeAb_null_danach l
    unfold vereinbarungZulaessig
    rw [h0, h1, h2, dreiMonate_null_danach]
    simp [List.all_append]

/-- Acht Stunden an einem Stück, vier Stunden länger binnen 14 Tagen; fällt der 14. Tag auf Samstag, bis Montag offen. -/
theorem azg_ruf_unterbrechung :
    unterbrechungZulaessig argKalender ⟨2026, 3, 2⟩ [480, 120] (some ⟨2026, 3, 16⟩) 240 = .ja ∧
    unterbrechungZulaessig argKalender ⟨2026, 3, 2⟩ [480, 120] (some ⟨2026, 3, 17⟩) 240 = .nein ∧
    unterbrechungZulaessig argKalender ⟨2026, 3, 7⟩ [480] (some ⟨2026, 3, 21⟩) 240 = .ja ∧
    unterbrechungZulaessig argKalender ⟨2026, 3, 7⟩ [480] (some ⟨2026, 3, 23⟩) 240 = .offen ∧
    unterbrechungZulaessig argKalender ⟨2026, 3, 7⟩ [480] (some ⟨2026, 3, 24⟩) 240 = .nein ∧
    unterbrechungZulaessig argKalender ⟨2026, 3, 2⟩ [479, 300] (some ⟨2026, 3, 3⟩) 240 = .nein ∧
    unterbrechungZulaessig argKalender ⟨2026, 3, 2⟩ [480] (some ⟨2026, 3, 3⟩) 239 = .nein ∧
    unterbrechungZulaessig argKalender ⟨2026, 3, 2⟩ [480] none 240 = .nein ∧
    unterbrechungZulaessig argKalender ⟨2026, 3, 2⟩ [480] (some ⟨2026, 3, 2⟩) 240 = .offen ∧
    unterbrechungZulaessig argKalender ⟨2018, 9, 1⟩ [480] (some ⟨2018, 9, 2⟩) 240 = .ja ∧
    unterbrechungZulaessig argKalender ⟨2018, 8, 31⟩ [480] (some ⟨2018, 9, 1⟩) 240 = .offen := by
  decide +kernel

/-- Bloße Rufbereitschaft nur bei freiem Aufenthaltsort; bei ganz erheblichen Einschränkungen offen. -/
theorem azg_ruf_abgrenzung :
    blosseRufbereitschaft true .nein = .ja ∧ blosseRufbereitschaft false .nein = .nein ∧ blosseRufbereitschaft true .ja = .offen ∧
    blosseRufbereitschaft true .offen = .offen := by decide

/-- Reisezeit nur ohne Arbeit während der Fahrt. -/
theorem azg_reise_begriff :
    reisezeitLiegtVor true true true false = true ∧ reisezeitLiegtVor true true true true = false ∧
    reisezeitLiegtVor false true true false = false ∧ reisezeitLiegtVor true false true false = false ∧
    reisezeitLiegtVor true true false false = false := by decide

/-- Die Reise darf über die Grenze gehen, die Arbeit nicht; mit Arbeit nach der Reise offen; Anrechnung des späteren Beginns. -/
theorem azg_reise_hoechstgrenze :
    tagMitReise 480 360 720 false = ⟨840, .nein⟩ ∧ tagMitReise 240 600 720 true = ⟨840, .offen⟩ ∧
    tagMitReise 240 480 720 true = ⟨720, .nein⟩ ∧ tagMitReise 240 481 720 true = ⟨721, .offen⟩ ∧
    tagMitReise 720 1 720 false = ⟨721, .nein⟩ ∧ tagMitReise 720 1 720 true = ⟨721, .offen⟩ ∧
    tagMitReise 721 0 720 true = ⟨721, .ja⟩ ∧ tagMitReise 721 0 720 false = ⟨721, .ja⟩ ∧
    anzurechnendeMinuten true 480 540 = 60 ∧ anzurechnendeMinuten true 540 480 = 0 ∧ anzurechnendeMinuten false 480 540 = 0 := by
  decide

/-- Ruhezeit nach der Reise an den Grenzen von elf und acht Stunden; zweimal je Woche. -/
theorem azg_reise_ruhezeit :
    reiseRuhezeitOk 660 .nein false false false = .ja ∧ reiseRuhezeitOk 659 .nein false false false = .nein ∧
    reiseRuhezeitOk 480 .nein true false false = .ja ∧ reiseRuhezeitOk 479 .nein true false false = .nein ∧
    reiseRuhezeitOk 480 .ja false false false = .ja ∧ reiseRuhezeitOk 479 .ja false false false = .offen ∧
    reiseRuhezeitOk 600 .nein false true false = .ja ∧ reiseRuhezeitOk 540 .nein false true false = .nein ∧
    reiseRuhezeitOk 540 .nein false true true = .ja ∧ reiseRuhezeitOk 660 .offen false false false = .ja ∧ reiseRuhezeitOk 600 .offen false false false = .offen ∧
    reiseRuhezeitOk 480 .offen true false false = .ja ∧ reiseRuhezeitOk 479 .offen true true true = .offen ∧
    verkuerzungenOk 1 1 = true ∧ verkuerzungenOk 2 1 = false ∧ verkuerzungenOk 0 2 = true ∧ verkuerzungenOk 3 0 = false := by
  decide +kernel

end AustrianLawLean.AZG.Rufbereitschaft20a
