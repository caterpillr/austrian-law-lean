import AustrianLawLean.StGG.Grundrechte

/-!
# Zugang zu öffentlichen Ämtern (Art 3 StGG)

Fassung: RIS, 10. Dezember 2026 (AP 191, Lauf 2), CC BY 4.0. Staatsgrundgesetz über die allgemeinen Rechte der Staatsbürger (Gesetzesnummer 10000006): Art 3 `NOR12000060`.

* **Art 3 StGG:** „Die öffentlichen Aemter sind für alle Staatsbürger gleich zugänglich. Für Ausländer wird der Eintritt in dieselben von der Erwerbung des
  österreichischen Staatsbürgerrechtes abhängig gemacht.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "StGG Art3" --gericht Vfgh --text`, 16 Treffer, die unten zitierten Rechtssätze im Volltext gelesen):

* **VfGH B70/94** (10. 10. 1995, ECLI:AT:VFGH:1995:B70.1994): „Zu den „öffentlichen Ämtern“ iSd Art3 Abs2 StGG zählen nicht allein jene, die bei Bund, Ländern und Gemeinden
  eingerichet sind, sondern auch solche, die bei sonstigen öffentlichrechtlichen Rechtsträgern, insbesondere Körperschaften (und Anstalten) des öffentlichen Rechtes, bestehen (siehe VfSlg 7548/1975).
  Für ein „öffentliches Amt“ iSd Art3 StGG ist auch die damit verbundene Besorgung hoheitlicher Aufgaben kennzeichnend.“ Und: „Durch diese Verfassungsnorm ist dem einfachen Gesetzgeber die Einräumung (auch)
  des passiven Wahlrechtes für die Wahl des Zentralausschusses der Österreichischen Hochschülerschaft an ordentliche Hörer, die die österreichische Staatsbürgerschaft nicht besitzen, verwehrt.“
  Das trägt den Amtsbegriff (`Sachverhalt.oeffentlichesAmt`, eine Wertung) und die Auslegung des Satzes 2 (`Ergebnis.staatsbuergerschaftVorausgesetzt`) **für den entschiedenen Fall**: Der Rechtssatz betrifft das
  passive Wahlrecht für das Organ einer Körperschaft öffentlichen Rechts (Zentralausschuss der Hochschülerschaft). Dass der einfache Gesetzgeber Nicht-Staatsbürgern den Eintritt in **jedes** öffentliche Amt
  nicht einräumen darf, ist die **Verallgemeinerung** (Lesart) des Modells. Dass die Entscheidung von 1995 noch die heutige Lesart trägt, ist nicht nachgeprüft.
* **VfGH WII-1/96** (14. 3. 1997, ECLI:AT:VFGH:1997:WII1.1996), im Wortlaut: „Eine Verletzung des Rechts auf gleiche Zugänglichkeit der öffentlichen Ämter (Art3 StGG) ist nur in jenen Fällen gegeben,
  in denen einer Person die Bewerbung um ein öffentliches Amt verweigert wird.“ Das trägt `Sachverhalt.bewerbungVerweigert`.
* **VfGH G181/02** (29. 11. 2002): „Eine Verletzung des in Art3 StGG verankerten verfassungsgesetzlich gewährleisteten Rechts auf Bewerbung um ein öffentliches Amt ist auszuschließen, weil diese Verfassungsnorm keinen
  Rechtsanspruch auf Bestellung zum Fleischuntersuchungstierarzt gewährt.“ Das trägt: Art 3 gibt das Recht auf Bewerbung, keinen Anspruch auf Bestellung (`kein_anspruch_auf_bestellung`).
* **VfGH B803/2013** (12. 3. 2014, ECLI:AT:VFGH:2014:B803.2013), zu Art 3 StGG: „… der auch für die Auslegung des Art3 StGG heranzuziehende Art7 Abs2 B-VG“ (siehe `BVG/Gleichstellung.lean`); der Satz ist bedingt formuliert („die Anwendbarkeit des Art3 StGG vorausgesetzt“), der Rechtssatz stellt die Anwendbarkeit nicht fest.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Tatsachen: Staatsbürgerschaft, ob die Bewerbung verweigert wurde. Wertungen (Voreinstellung `offen`): ob ein „öffentliches Amt“ vorliegt, ob der Zugang **ungleich** geregelt oder gehandhabt ist, ob die Differenzierung
sachlich ist. **Verbindung statt Doppelung:** Für Staatsbürger ruft das Modul `StGG.Grundrechte.gleichheit_pruefe` auf (Ungleichbehandlung = öffentliches Amt und ungleicher Zugang); Art 3 Satz 1 ist so der Gleichheitssatz
für den Amtszugang (**Lesart**: Der Wortlaut „gleich zugänglich“ fordert die Gleichbehandlung; ob sachliche Differenzierungen (Eignung) zulässig sind, entscheidet die Sachlichkeit, was im
gelesenen Rechtssatz zu Art 3 nicht ausgesprochen ist). Das Ergebnis hat den Ausgang `Ergebnis.offen`.

## Spannungen

### Der Wortlaut sagt „wird abhängig gemacht“, der VfGH liest ein Verbot der Einräumung
**Art:** Ergänzung

**Wortlaut:** Art 3 Satz 2 StGG „Für Ausländer wird der Eintritt in dieselben von der Erwerbung des österreichischen Staatsbürgerrechtes abhängig gemacht.“ (`NOR12000060`)

**Rechtsprechung:** VfGH B70/94, 10. 10. 1995: „Durch diese Verfassungsnorm ist dem einfachen Gesetzgeber die Einräumung (auch) des passiven Wahlrechtes … an ordentliche Hörer, die die österreichische Staatsbürgerschaft nicht besitzen, verwehrt.“

**Modell:** Das Modell folgt der Rechtsprechung und verallgemeinert sie (**Lesart**: B70/94 betrifft das passive Wahlrecht für das Organ einer Körperschaft öffentlichen Rechts): Ein Fremder bekommt bei einem
öffentlichen Amt das Ergebnis `staatsbuergerschaftVorausgesetzt`, nicht „Zugang gleich zugänglich“ (`fremde_brauchen_staatsbuergerschaft`). Unionsrechtliche Ausnahmen sind nicht gelesen und nicht modelliert.

## Befunde

* **Fremde (`fremde_brauchen_staatsbuergerschaft`):** Für einen Nicht-Staatsbürger ist bei einem öffentlichen Amt der Eintritt von der Staatsbürgerschaft abhängig (Satz 2); das ist **keine** Ungleichbehandlung im Sinn des Satzes 1.
* **Kein Anspruch auf Bestellung (`kein_anspruch_auf_bestellung`):** Wird die Bewerbung nicht verweigert, ist Art 3 nicht verletzt, auch wenn jemand nicht bestellt wird (WII-1/96, G181/02).
* **Verbindung zum Gleichheitssatz (`staatsbuerger_wie_gleichheit`).**
* **Eine getroffene Entscheidung kippt nicht (`pruefe_bestimmt_bleibt`).**

## Nicht modelliert

* Unionsrechtliche Ausnahmen, Landesrecht, die Abgrenzung „öffentliches Amt“ im Einzelnen (Wertung), das Verhältnis zu Art 7 Abs 4 B-VG (politische Rechte öffentlich Bediensteter: `BVG/Gleichstellung.lean`), die
Staatsbürgerschaft selbst (`StbG/Verleihung.lean`; der Fall 7.14, `Faelle/ZugangZumAmt.lean`, verbindet beides).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Aemter

open Grundlagen.Wertung
open StGG.Grundrechte (GleichheitsErgebnis gleichheit_pruefe)

/-- Stufen. -/
inductive Stufe where
  | amt
  | ungleichheit
  | sachlichkeit
  deriving DecidableEq, Repr

/-- Warum Art 3 nicht einschlägig ist. -/
inductive KeinFall where
  /-- Kein öffentliches Amt. -/
  | keinAmt
  /-- Der Zugang wird für Staatsbürger gleich geregelt. -/
  | keineUngleichbehandlung
  deriving DecidableEq, Repr

/-- Ergebnis. -/
inductive Ergebnis where
  /-- Art 3 ist nicht der Maßstab. Nicht „zulässig“. -/
  | nichtBetroffen (grund : KeinFall)
  /-- Fremder bei einem öffentlichen Amt: der Eintritt hängt von der Staatsbürgerschaft ab (Satz 2; B70/94). -/
  | staatsbuergerschaftVorausgesetzt
  /-- Staatsbürger: ungleicher Zugang, sachlich gerechtfertigt. -/
  | sachlichGerechtfertigt
  /-- Staatsbürger: ungleicher Zugang, unsachlich. -/
  | unsachlich
  /-- Nicht entschieden; nie wie „zulässig“ zu lesen. -/
  | offen (stufe : Stufe)
  deriving DecidableEq, Repr

/-- Ein Sachverhalt. -/
structure Sachverhalt where
  /-- Ist die Person österreichischer Staatsbürger (Tatsache)? -/
  staatsbuerger : Bool
  /-- Wurde die Bewerbung verweigert (Tatsache; WII-1/96)? -/
  bewerbungVerweigert : Bool
  /-- Ist es ein „öffentliches Amt“ (hoheitliche Aufgaben; auch bei sonstigen öffentlich-rechtlichen Rechtsträgern, B70/94)? -/
  oeffentlichesAmt : Wertung := .offen
  /-- Ist der Zugang für Staatsbürger ungleich geregelt oder gehandhabt (Wertung)? -/
  ungleicherZugang : Wertung := .offen
  /-- Ist die Differenzierung sachlich gerechtfertigt (Wertung)? -/
  sachlich : Wertung := .offen
  deriving DecidableEq, Repr

/-- Art 3 StGG. **Reihenfolge:** Kein öffentliches Amt (`nein`): `nichtBetroffen`. Fremder und Amt `ja`: `staatsbuergerschaftVorausgesetzt`; Fremder und Amt offen: `offen` (Stufe Amt).
    Staatsbürger: Der Gleichheitssatz `StGG.Grundrechte.gleichheit_pruefe` (Ungleichbehandlung = Amt und ungleicher Zugang). -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if s.oeffentlichesAmt = .nein then .nichtBetroffen .keinAmt
  else if s.staatsbuerger = false then
    (if s.oeffentlichesAmt = .ja then .staatsbuergerschaftVorausgesetzt else .offen .amt)
  else match gleichheit_pruefe true (Wertung.und s.oeffentlichesAmt s.ungleicherZugang) s.sachlich with
    | .nichtBetroffen => .nichtBetroffen .keineUngleichbehandlung
    | .keineUngleichbehandlung => .nichtBetroffen .keineUngleichbehandlung
    | .sachlichGerechtfertigt => .sachlichGerechtfertigt
    | .unsachlich => .unsachlich
    | .offen => .offen (if Wertung.und s.oeffentlichesAmt s.ungleicherZugang = .offen then
        (if s.oeffentlichesAmt = .offen then .amt else .ungleichheit) else .sachlichkeit)

/-- Ist das Recht nach Art 3 StGG verletzt? Nur, wenn der Zugang unsachlich ungleich ist **und** die Bewerbung verweigert wurde (WII-1/96); `offen`, solange die Prüfung offen ist.
    `nein` heißt: Art 3 ist nicht verletzt, nicht „die Maßnahme ist zulässig“. -/
def rechtVerletzt (s : Sachverhalt) : Wertung :=
  match pruefe s with
  | .unsachlich => Wertung.ofBool s.bewerbungVerweigert
  | .offen _ => if s.bewerbungVerweigert then .offen else .nein
  | _ => .nein

/-- **Kein Anspruch auf Bestellung:** Ohne verweigerte Bewerbung ist Art 3 nicht verletzt, gleich wie die Prüfung ausgeht (WII-1/96, G181/02). -/
theorem kein_anspruch_auf_bestellung (s : Sachverhalt) (h : s.bewerbungVerweigert = false) : rechtVerletzt s = .nein := by
  unfold rechtVerletzt
  split <;> simp_all [Wertung.ofBool]

/-- Fremde brauchen bei einem öffentlichen Amt die Staatsbürgerschaft (Satz 2). -/
theorem fremde_brauchen_staatsbuergerschaft (s : Sachverhalt) (hs : s.staatsbuerger = false) (ha : s.oeffentlichesAmt = .ja) :
    pruefe s = .staatsbuergerschaftVorausgesetzt := by
  simp [pruefe, hs, ha]

/-- Ein Staatsbürger bei einem öffentlichen Amt mit ungleichem Zugang: das Ergebnis folgt `gleichheit_pruefe`. -/
theorem staatsbuerger_wie_gleichheit (s : Sachverhalt) (hs : s.staatsbuerger = true) (ha : s.oeffentlichesAmt = .ja)
    (hu : s.ungleicherZugang = .ja) :
    (pruefe s = .sachlichGerechtfertigt ↔ gleichheit_pruefe true .ja s.sachlich = .sachlichGerechtfertigt) ∧
    (pruefe s = .unsachlich ↔ gleichheit_pruefe true .ja s.sachlich = .unsachlich) := by
  obtain ⟨sb, bv, a, u, sa⟩ := s
  simp only at hs ha hu
  subst hs ha hu
  cases sa <;> simp [pruefe, gleichheit_pruefe, Wertung.und]

/-- Ein Beispielsachverhalt. -/
def beispiel : Sachverhalt := { staatsbuerger := true, bewerbungVerweigert := true, oeffentlichesAmt := .ja, ungleicherZugang := .ja }

/-- Nicht-Leerheit: jeder Ausgang erreichbar. -/
example :
    pruefe { beispiel with sachlich := .ja } = .sachlichGerechtfertigt ∧
    pruefe { beispiel with sachlich := .nein } = .unsachlich ∧
    pruefe { beispiel with sachlich := .offen } = .offen .sachlichkeit ∧
    pruefe { beispiel with oeffentlichesAmt := .nein } = .nichtBetroffen .keinAmt ∧
    pruefe { beispiel with ungleicherZugang := .nein } = .nichtBetroffen .keineUngleichbehandlung ∧
    pruefe { beispiel with ungleicherZugang := .offen } = .offen .ungleichheit ∧
    pruefe { beispiel with oeffentlichesAmt := .offen } = .offen .amt ∧
    pruefe { beispiel with staatsbuerger := false } = .staatsbuergerschaftVorausgesetzt ∧
    pruefe { beispiel with staatsbuerger := false, oeffentlichesAmt := .offen } = .offen .amt ∧
    rechtVerletzt { beispiel with sachlich := .nein } = .ja ∧
    rechtVerletzt { beispiel with sachlich := .nein, bewerbungVerweigert := false } = .nein := by decide

/-- Eine Verfeinerung der Wertungen (Tatsachen gleich). -/
def Sachverhalt.Verfeinert (s s' : Sachverhalt) : Prop :=
  s.staatsbuerger = s'.staatsbuerger ∧ s.bewerbungVerweigert = s'.bewerbungVerweigert ∧
  Wertung.Verfeinert s.oeffentlichesAmt s'.oeffentlichesAmt ∧ Wertung.Verfeinert s.ungleicherZugang s'.ungleicherZugang ∧
  Wertung.Verfeinert s.sachlich s'.sachlich

/-- Gleich bis auf den Grund einer Unanwendbarkeit. -/
def Ergebnis.GleichBisAufGrund (e e' : Ergebnis) : Prop :=
  match e, e' with
  | .nichtBetroffen _, .nichtBetroffen _ => True
  | .staatsbuergerschaftVorausgesetzt, .staatsbuergerschaftVorausgesetzt => True
  | .sachlichGerechtfertigt, .sachlichGerechtfertigt => True
  | .unsachlich, .unsachlich => True
  | _, _ => False

/-- **Eine getroffene Entscheidung kippt nie.** -/
theorem pruefe_bestimmt_bleibt {s s' : Sachverhalt} (h : s.Verfeinert s') (hb : ∀ st, pruefe s ≠ .offen st) :
    (pruefe s).GleichBisAufGrund (pruefe s') := by
  obtain ⟨sb, bv, a, u, sa⟩ := s
  obtain ⟨sb', bv', a', u', sa'⟩ := s'
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  simp only at h1 h2 h3 h4 h5
  subst h1 h2
  unfold Wertung.Verfeinert at h3 h4 h5
  cases sb <;> cases a <;> cases a' <;> simp at h3 <;> cases u <;> cases u' <;> simp at h4 <;> cases sa <;> cases sa' <;> simp at h5 <;>
    simp_all [pruefe, gleichheit_pruefe, Wertung.und, Ergebnis.GleichBisAufGrund]

end AustrianLawLean.StGG.Aemter
