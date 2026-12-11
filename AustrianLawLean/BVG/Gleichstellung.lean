import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.APG.Pension

/-!
# Gleichstellung von Frauen und Männern, Amtsbezeichnungen, politische Rechte (Art 7 Abs 2 bis 4 B-VG)

Fassung: RIS, 10. Dezember 2026 (AP 191, Lauf 2), CC BY 4.0. Bundes-Verfassungsgesetz (Gesetzesnummer 10000138): Art 7 `NOR40152496`.

* **Art 7 Abs 2 B-VG:** „(2) Bund, Länder und Gemeinden bekennen sich zur tatsächlichen Gleichstellung von Mann und Frau. Maßnahmen zur Förderung
  der faktischen Gleichstellung von Frauen und Männern insbesondere durch Beseitigung tatsächlich bestehender Ungleichheiten sind zulässig.“
* **Art 7 Abs 3 B-VG:** „(3) Amtsbezeichnungen können in der Form verwendet werden, die das Geschlecht des Amtsinhabers oder der Amtsinhaberin zum
  Ausdruck bringt. Gleiches gilt für Titel, akademische Grade und Berufsbezeichnungen.“
* **Art 7 Abs 4 B-VG:** „(4) Den öffentlich Bediensteten, einschließlich der Angehörigen des Bundesheeres, ist die ungeschmälerte Ausübung ihrer
  politischen Rechte gewährleistet.“

(Abs 1: `BVG/Gleichheit.lean`.)

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "B-VG Art7 Abs2" --gericht Vfgh`, 47 Treffer; `… "B-VG Art7 Abs4"`, 7 Treffer):

* **VfGH B803/2013** (12. 3. 2014, ECLI:AT:VFGH:2014:B803.2013): „Im Hinblick auf Art7 Abs1 Satz 2 B-VG müssen besondere Gründe vorliegen, um eine
  am Geschlecht anknüpfende gesetzliche Differenzierung nicht als Diskriminierung zu erweisen. Eine solche besondere sachliche Rechtfertigung kann
  sich insbesondere daraus ergeben, dass die gesetzliche Regelung iSd Art7 Abs2 B-VG Maßnahmen zur Förderung … enthält. Gesetzliche Maßnahmen, die
  eine nachgewiesene strukturelle Ungleichheit von Männern und Frauen tatsächlich ausgleichen sollen, können daher als rechtliche
  Ungleichbehandlung gerechtfertigt sein, …“ (Auslassungen wie im Rechtssatz). Der Rechtssatz sagt „können … gerechtfertigt sein“, der Wortlaut
  „sind zulässig“ (siehe Spannung). Der Rechtssatz nennt die nachgewiesene strukturelle Ungleichheit als Fall, in dem eine besondere sachliche Rechtfertigung vorliegen
  „kann“ („insbesondere“); dass ohne diesen Nachweis nie ein Rechtfertigungsgrund nach Abs 2 vorliegt, steht dort **nicht** (Umkehrschluss, **Lesart** des Modells).
* **VfGH B1886/99** (26. 9. 2000, ECLI:AT:VFGH:2000:B1886.1999): gibt den Wortlaut des Art 7 Abs 4 B-VG wieder (die ungeschmälerte Ausübung der
  politischen Rechte); mehr trägt der Rechtssatz für das Modell nicht.
* **VfGH B1202/02** (10. 12. 2003, ECLI:AT:VFGH:2003:B1202.2002), sinngemäß: Einem öffentlich Bediensteten, der amtsführender Stadtrat (Mitglied einer Landesregierung) wurde, ist
  nach der Verfassungsbestimmung des § 2 Abs 1 UnvereinbarkeitsG 1983 die Ausübung eines Berufes mit Erwerbsabsicht untersagt; seine Außerdienststellung ist daher
  „bundesverfassungsgesetzlich geradezu geboten“, und gegen die dienstrechtlichen Konsequenzen bestehen mit Blick auf Art 7 Abs 4 B-VG keine verfassungsrechtlichen Bedenken. Das
  trägt die Ausnahme verfassungsrechtliche Gebotenheit in `abs4_pruefe` für diesen Fall (ein Regierungsamt mit Berufsverbot, nicht ein bloßes Mandat oder eine Kandidatur); eine weitere
  Ausnahme ist **nicht gelesen**.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Abs 2** (`abs2_pruefe`): Ob die Maßnahme eine Fördermaßnahme ist und ob eine strukturelle Ungleichheit nachgewiesen ist, sind `Wertung`en mit
  Voreinstellung `offen`; ob sie am Geschlecht anknüpft, ist eine Tatsache. Das Ergebnis `rechtfertigungMoeglich` heißt **nicht „zulässig“**:
  Es gibt nur an, dass Abs 2 einen Rechtfertigungsgrund liefert (so B803/2013); `Abs2Ergebnis.offen` ist nie wie „zulässig“ zu lesen.
* **Abs 3** (`abs3_zulaessig`): Der Wortlaut sagt, welche Form verwendet werden **kann**, nicht, dass jede andere verboten sei. Die
  geschlechtsspezifische Form ist `ja`, jede andere `offen` (nie `nein`: aus dem Fehlen einer ausdrücklichen Gestattung folgt kein Verbot, und für die
  generische Form ist hier nichts gelesen).
* **Abs 4** (`abs4_pruefe`): Beschränkung ist eine Wertung, ebenso, ob sie verfassungsrechtlich geboten ist (B1202/02).

## Spannungen

### Der Wortlaut erklärt Fördermaßnahmen für zulässig, der VfGH nennt als Rechtfertigung eine nachgewiesene strukturelle Ungleichheit
**Art:** Ergänzung

**Wortlaut:** Art 7 Abs 2 Satz 2 B-VG „Maßnahmen zur Förderung der faktischen Gleichstellung von Frauen und Männern insbesondere durch Beseitigung
tatsächlich bestehender Ungleichheiten sind zulässig.“ (`NOR40152496`)

**Rechtsprechung:** VfGH B803/2013, 12. 3. 2014: „Gesetzliche Maßnahmen, die eine nachgewiesene strukturelle Ungleichheit von Männern und Frauen
tatsächlich ausgleichen sollen, können daher als rechtliche Ungleichbehandlung gerechtfertigt sein, …“

**Modell:** Das Modell verlangt für `rechtfertigungMoeglich` Fördermaßnahme **und** nachgewiesene strukturelle Ungleichheit (`abs2_pruefe`). Das ist eine **Lesart**: Der Rechtssatz
sagt, dass solche Maßnahmen gerechtfertigt sein „können“; dass es ohne den Nachweis nie einen Rechtfertigungsgrund nach Abs 2 gibt, steht dort nicht. Der Wortlaut allein würde schon bei
einer Fördermaßnahme „zulässig“ sagen (`wortlautZulaessig`); `wortlaut_ungleich_rechtsprechung` zeigt den Unterschied an einem Beispiel.

## Befunde

* **Förderung ist ein Rechtfertigungsgrund, kein Freibrief (`abs2_nie_zulaessig_ohne_nachweis`):** Ohne nachgewiesene strukturelle Ungleichheit
  gibt es im Modell kein `rechtfertigungMoeglich` (Lesart nach B803/2013, Umkehrschluss); ist der Nachweis offen, ist das Ergebnis offen.
* **Abs 3 sagt nichts gegen die andere Form (`abs3_andere_form_offen`).**
* **Abs 4 mit Ausnahme (`abs4_gewaehrleistet`):** Eine Beschränkung politischer Rechte öffentlich Bediensteter ist nach dem Wortlaut „geschmälert“,
  außer sie ist verfassungsrechtlich geboten (B1202/02).
* **Eine getroffene Entscheidung kippt nicht (`abs2_bestimmt_bleibt`, `abs4_bestimmt_bleibt`).**

## Nicht modelliert

* Der Maßstab der Verhältnismäßigkeit einer Fördermaßnahme, die Abgrenzung „faktisch“ gegenüber „formal“, die Abgrenzung des Personenkreises
  „öffentlich Bedienstete“ (Tatsache `oeffentlichBediensteter`), Abs 3 für sonstige Titel im Einzelnen. Der Zusammenhang mit der gesetzlichen
  Pension (`BVG/Altersgrenzen.lean`) und mit Art 7 Abs 1 (`BVG/Gleichheit.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Gleichstellung

open Grundlagen.Wertung

/-- Ergebnis der Prüfung nach Art 7 Abs 2 B-VG. -/
inductive Abs2Ergebnis where
  /-- Die Maßnahme knüpft nicht am Geschlecht an; Abs 2 ist nicht der Maßstab (das sagt nichts über Zulässigkeit). -/
  | nichtBetroffen
  /-- Abs 2 liefert einen Rechtfertigungsgrund (B803/2013: „können … gerechtfertigt sein“). Nicht „zulässig“: die übrige Prüfung bleibt. -/
  | rechtfertigungMoeglich
  /-- Abs 2 trägt die Differenzierung nicht (keine Fördermaßnahme oder keine nachgewiesene strukturelle Ungleichheit). Nicht „verboten“. -/
  | tragtNicht
  /-- Nicht entschieden; nie wie „zulässig“ zu lesen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 7 Abs 2: knüpft die Maßnahme am Geschlecht an (Tatsache), ist sie eine Fördermaßnahme (`foerdermassnahme`: „Maßnahmen zur Förderung der faktischen
    Gleichstellung … durch Beseitigung tatsächlich bestehender Ungleichheiten“), ist eine strukturelle Ungleichheit nachgewiesen und gleicht die Maßnahme sie
    aus (`strukturell`, B803/2013)? Beide Wertungen müssen `ja` sein. -/
def abs2_pruefe (anGeschlecht : Bool) (foerdermassnahme strukturell : Wertung) : Abs2Ergebnis :=
  if anGeschlecht = false then .nichtBetroffen
  else match Wertung.und foerdermassnahme strukturell with
    | .ja => .rechtfertigungMoeglich
    | .nein => .tragtNicht
    | .offen => .offen

/-- Nach dem bloßen **Wortlaut** („sind zulässig“): schon die Fördermaßnahme genügt. -/
def wortlautZulaessig (foerdermassnahme : Wertung) : Wertung := foerdermassnahme

/-- Eine Fördermaßnahme ohne nachgewiesene strukturelle Ungleichheit: der Wortlaut sagt `ja`, die Rechtsprechungs-Lesart `tragtNicht`. -/
theorem wortlaut_ungleich_rechtsprechung :
    wortlautZulaessig .ja = .ja ∧ abs2_pruefe true .ja .nein = .tragtNicht := by decide

/-- Ohne nachgewiesene strukturelle Ungleichheit (`nein`) gibt es kein `rechtfertigungMoeglich`, bei offenem Nachweis nur `offen` (oder `tragtNicht`). -/
theorem abs2_nie_zulaessig_ohne_nachweis (f : Wertung) :
    abs2_pruefe true f .nein ≠ .rechtfertigungMoeglich ∧ abs2_pruefe true f .offen ≠ .rechtfertigungMoeglich := by
  cases f <;> decide

/-- Jedes Ergebnis ist erreichbar. -/
example :
    abs2_pruefe false .ja .ja = .nichtBetroffen ∧ abs2_pruefe true .ja .ja = .rechtfertigungMoeglich ∧
    abs2_pruefe true .nein .ja = .tragtNicht ∧ abs2_pruefe true .ja .offen = .offen := by decide

/-- Monotonie: Ist das Ergebnis schon entschieden (nicht `offen`), bleibt es bei jeder Entscheidung der offenen Wertungen. -/
theorem abs2_bestimmt_bleibt (an : Bool) {f f' s s' : Wertung} (hf : Wertung.Verfeinert f f') (hs : Wertung.Verfeinert s s')
    (hb : abs2_pruefe an f s ≠ .offen) : abs2_pruefe an f' s' = abs2_pruefe an f s := by
  unfold Wertung.Verfeinert at hf hs
  cases an <;> cases f <;> cases f' <;> simp at hf <;> cases s <;> cases s' <;> simp at hs <;>
    simp_all [abs2_pruefe, Wertung.und]

/-- Abs 3: Ist eine Form (`form`) die, die das Geschlecht der Amtsinhaberin oder des Amtsinhabers zum Ausdruck bringt (`geschlecht` der Person)?
    Die geschlechtsspezifische Form: `ja`. Jede andere (auch die generische): `offen`, **nie `nein`** (der Wortlaut sagt nur, was verwendet werden
    kann). Satz 2 (Titel, akademische Grade, Berufsbezeichnungen) gilt gleich. -/
def abs3_zulaessig (geschlecht form : APG.Pension.Geschlecht) : Wertung :=
  if form = geschlecht then .ja else .offen

theorem abs3_andere_form_offen (g f : APG.Pension.Geschlecht) (h : f ≠ g) : abs3_zulaessig g f = .offen := by
  simp [abs3_zulaessig, h]

theorem abs3_eigene_form_ja (g : APG.Pension.Geschlecht) : abs3_zulaessig g g = .ja := by
  simp [abs3_zulaessig]

/-- Abs 3 sagt nie `nein`. -/
theorem abs3_nie_nein (g f : APG.Pension.Geschlecht) : abs3_zulaessig g f ≠ .nein := by
  unfold abs3_zulaessig; split <;> decide

/-- Ergebnis der Prüfung nach Art 7 Abs 4 B-VG. -/
inductive Abs4Ergebnis where
  /-- Kein öffentlich Bediensteter oder keine Beschränkung. Nicht „zulässig“. -/
  | nichtBetroffen
  /-- Die Ausübung ist geschmälert, ohne dass eine verfassungsrechtliche Gebotenheit feststeht (Wortlaut: „ungeschmälert“). -/
  | geschmaelert
  /-- Die Beschränkung ist bundesverfassungsrechtlich geboten (B1202/02). -/
  | verfassungsrechtlichGeboten
  | offen
  deriving DecidableEq, Repr

/-- Art 7 Abs 4: öffentlich Bediensteter (Tatsache), Beschränkung der politischen Rechte (`beschraenkt`) und Gebotenheit (`geboten`) als Wertungen.
    Eine **feststehende** Nicht-Beschränkung schlägt `offen`. -/
def abs4_pruefe (oeffentlichBediensteter : Bool) (beschraenkt geboten : Wertung) : Abs4Ergebnis :=
  if oeffentlichBediensteter = false then .nichtBetroffen
  else match beschraenkt with
    | .nein => .nichtBetroffen
    | .offen => .offen
    | .ja => match geboten with
      | .ja => .verfassungsrechtlichGeboten
      | .nein => .geschmaelert
      | .offen => .offen

/-- Eine Beschränkung ist, wenn sie feststeht und nicht verfassungsrechtlich geboten ist, nach dem Wortlaut „geschmälert“. -/
theorem abs4_gewaehrleistet :
    abs4_pruefe true .ja .nein = .geschmaelert ∧ abs4_pruefe true .ja .ja = .verfassungsrechtlichGeboten ∧
    abs4_pruefe true .ja .offen = .offen ∧ abs4_pruefe true .nein .offen = .nichtBetroffen ∧
    abs4_pruefe false .ja .nein = .nichtBetroffen ∧ abs4_pruefe true .offen .nein = .offen := by decide

theorem abs4_bestimmt_bleibt (b : Bool) {x x' g g' : Wertung} (hx : Wertung.Verfeinert x x') (hg : Wertung.Verfeinert g g')
    (hb : abs4_pruefe b x g ≠ .offen) : abs4_pruefe b x' g' = abs4_pruefe b x g := by
  unfold Wertung.Verfeinert at hx hg
  cases b <;> cases x <;> cases x' <;> simp at hx <;> cases g <;> cases g' <;> simp at hg <;> simp_all [abs4_pruefe]

end AustrianLawLean.BVG.Gleichstellung
