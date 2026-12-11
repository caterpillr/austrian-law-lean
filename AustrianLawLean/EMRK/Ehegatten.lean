import AustrianLawLean.BVG.Gleichheit
import AustrianLawLean.EheG.Aufteilung
import AustrianLawLean.EheG.Ehefaehigkeit

/-!
# Gleichberechtigung der Ehegatten (Art 5 des 7. Zusatzprotokolls zur EMRK)

Fassung: RIS, 10. Dezember 2026 (AP 191, Lauf 2), CC BY 4.0. 7. Zusatzprotokoll (Gesetzesnummer 10000970, BGBl. Nr. 628/1988): § 0 `NOR11000973`
(„Verfassungsbestimmung“), Art 5 `NOR12016969`.

* **Art 5 des 7. ZP:** „Artikel 5 – Gleichberechtigung der Ehegatten Ehegatten haben untereinander und in ihren Beziehungen zu ihren Kindern gleiche
  Rechte und Pflichten privatrechtlicher Art hinsichtlich der Eheschließung, während der Ehe und bei Auflösung der Ehe. Dieser Artikel verwehrt es den
  Staaten nicht, die im Interesse der Kinder notwendigen Maßnahmen zu treffen.“

Die Erklärungen Österreichs im § 0 betreffen Art 2 (übergeordnete Gerichte) und die Art 3 und 4 (nur Strafverfahren); für Art 5 ist keine Erklärung gelesen.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "EMRK 7. ZP Art5" --gericht Vfgh --text`, 2 Treffer, beide gelesen; Justiz: 0 Treffer):

* **VfGH G227/92** (18. 12. 1993, ECLI:AT:VFGH:1993:G227.1992, zum Ehenamen nach § 93 ABGB), im Wortlaut: „Darf der Gesetzgeber ohne Verstoß gegen den Gleichheitssatz
  davon ausgehen, daß die notwendige Einigung auf einen gemeinsamen Familiennamen mangels ausdrücklicher Bestimmung auf den Namen des Mannes erfolgt ist, so kann
  auch kein Verstoß gegen Art5 7. ZP EMRK vorliegen. In dem dieser Annahme zugrundeliegenden Konzept haben nämlich die Ehegatten untereinander durchaus „gleiche
  Rechte und Pflichten privatrechtlicher Art hinsichtlich der Eheschließung“.“ Das trägt: Der VfGH leitet das Fehlen eines Verstoßes gegen Art 5 aus dem Gleichheitssatz ab
  (`Ergebnis.keinVerstoss .gleichheitssatz`). Die Umkehrung (ein Verstoß gegen den Gleichheitssatz sei ein Verstoß gegen Art 5) steht im Rechtssatz **nicht**.
* **VfGH G154/93; G171/94** (10. 10. 1995, ECLI:AT:VFGH:1995:G154.1993, zum Wort „allein“ in § 177 Abs 1 ABGB), im Wortlaut des Rechtssatzes: „Indem sie in den von ihr
  erfaßten Beziehungen Differenzierungen nach dem Geschlecht verbietet, schließt sie Regelungen nicht aus, die nach Auflösung der Ehe den früheren Ehegatten in bezug auf die aus
  der Ehe hervorgegangenen Kinder unterschiedliche Rechtspositionen zuweisen, sofern diese nur nicht an das Geschlecht anknüpfen.“ Der Rechtssatz liest Art 5 als Verbot von
  Differenzierungen nach dem Geschlecht (siehe Spannung) und lässt ihn auch nach Auflösung der Ehe gelten. Die **Kinderklausel (Satz 2) nennt er nicht**: Das Kindeswohl und die
  Verhältnismäßigkeit des Eingriffs prüft er an Art 8 EMRK und am Gleichheitssatz (so der Leitsatz: „sachliche Rechtfertigung der angefochtenen Bestimmung durch Bedachtnahme auf das
  Kindeswohl und Verhältnismäßigkeit des Eingriffs; … keine Verletzung des Grundsatzes der Gleichheit (der Rechte und Pflichten) von Mann und Frau in den familienrechtlichen
  Beziehungen“). Dass die Kinderklausel als Rechtfertigung trägt (`Ergebnis.keinVerstoss .kinderklausel`), ist im Modell der **Wortlaut** des Satzes 2, **kein** Inhalt dieses Rechtssatzes.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Tatsachen: ob Ehegatten betroffen sind, ob die Rechte oder Pflichten verschieden sind. Wertungen (Voreinstellung `offen`): ob es um Rechte und Pflichten „privatrechtlicher
Art“ geht, ob die Kinderklausel trägt (`kinderInteresse`: „im Interesse der Kinder notwendigen Maßnahmen“), ob der Gleichheitssatz gewahrt ist (`gleichheitssatz`).

**Verbindung statt Doppelung:** Den Gleichheitssatz prüft `BVG.Gleichheit.pruefe`; `gleichheitssatzAus` macht aus dessen `Ergebnis` die Wertung. **Lesart** (nach G227/92):
Ist der Gleichheitssatz gewahrt, liegt kein Verstoß gegen Art 5 vor. Ist er verletzt, ist das Ergebnis `verstoss` nur, wenn auch die Kinderklausel nicht trägt; das ist der
**Wortlaut** des Art 5 („gleiche Rechte und Pflichten“, Satz 2: „im Interesse der Kinder notwendigen Maßnahmen“), nicht ein gelesener Rechtssatz (G154/93 stellt auf das Geschlecht ab, siehe Spannung).

## Spannungen

### Der Wortlaut verlangt gleiche Rechte und Pflichten der Ehegatten, der VfGH liest ein Verbot von Differenzierungen nach dem Geschlecht
**Art:** Einschränkung

**Wortlaut:** Art 5 des 7. ZP „Ehegatten haben untereinander und in ihren Beziehungen zu ihren Kindern gleiche Rechte und Pflichten privatrechtlicher Art hinsichtlich der
Eheschließung, während der Ehe und bei Auflösung der Ehe.“ (`NOR12016969`)

**Rechtsprechung:** VfGH G154/93; G171/94, 10. 10. 1995: „Indem sie in den von ihr erfaßten Beziehungen Differenzierungen nach dem Geschlecht verbietet, schließt sie Regelungen nicht
aus, die nach Auflösung der Ehe den früheren Ehegatten in bezug auf die aus der Ehe hervorgegangenen Kinder unterschiedliche Rechtspositionen zuweisen, sofern diese nur nicht an das
Geschlecht anknüpfen.“

**Modell:** Das Modell folgt dem Wortlaut: `Sachverhalt.unterschiedlich` ist „Rechte oder Pflichten der Ehegatten unterscheiden sich“, ohne Anknüpfung am Geschlecht; ein `verstoss` gibt
es, wenn weder der Gleichheitssatz noch die Kinderklausel trägt (`verstoss_nur_ohne_rechtfertigung`). Der Rechtssatz stellt dagegen auf die Anknüpfung am Geschlecht ab; ob eine
Unterscheidung ohne diese Anknüpfung Art 5 verletzen kann, ist in den gelesenen Rechtssätzen nicht entschieden; das Modell hat dafür kein Merkmal.

## Befunde

* **Art 5 verbietet nach G154/93 Differenzierungen nach dem Geschlecht (der Wortlaut sagt nur „gleiche Rechte und Pflichten“); das Gesetz knüpft aber nicht daran an
  (`ausgleich_gleiche_regel`):** Die Ausgleichszahlung nach `EheG.Aufteilung.ausgleichszahlungAnB` hat keinen Parameter für das Geschlecht der Ehegatten; die Regel ist für A und B
  dieselbe (das folgt aus der Signatur, der Satz hält es fest).
* **Rundungsunterschied (`ausgleich_spiegel`):** Vertauscht man A und B (mit der Gegenquote `100 - q`), ergeben die beiden Zahlungen zusammen **0 oder 1 Cent**, nicht immer 0: Die Rundung (der
  Anteil von A wird abgerundet) belastet immer die als „A“ bezeichnete Seite um höchstens 1 Cent. Das hängt an der Benennung (A/B), nicht am Geschlecht; ob das unter Art 5 fällt,
  ist **offen** und nicht entschieden (kein Rechtssatz gelesen).
* **Eheschließung (`ehefaehig_beide_gleich`):** Die Ehefähigkeit (`EheG.Ehefaehigkeit.ehefaehig`) hängt für beide Verlobte von denselben Merkmalen (Alter, Entscheidungsfähigkeit) ab; die Regel ist
  für beide Verlobte dieselbe und vertauschbar. Das folgt aus der Signatur (kein Geschlechtsparameter); der Satz selbst ist die Vertauschbarkeit der Konjunktion und sagt über die
  Regel nichts, was die Signatur nicht schon zeigt.
* **Ohne Unterscheidung nichts zu prüfen (`gleich_nichtBetroffen`).** **Eine getroffene Entscheidung kippt nicht (`pruefe_bestimmt_bleibt`).**

## Nicht modelliert

* Die Abgrenzung „privatrechtlicher Art“ (Wertung `privatrechtlich`), „hinsichtlich der Eheschließung, während der Ehe und bei Auflösung der Ehe“ (die Phase), die Verhältnisse zu den
  Kindern im Einzelnen, eingetragene Partnerschaften, die Frage, ob Art 5 auch eine verschieden schwere Last bei gleicher Regel (mittelbar) erfasst.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Ehegatten

open Grundlagen.Wertung

/-- Ergebnis der Prüfung nach Art 5 des 7. ZP. -/
inductive Grund where
  /-- Der Gleichheitssatz ist gewahrt (G227/92). -/
  | gleichheitssatz
  /-- Die Kinderklausel (Satz 2) trägt (Wortlaut des Satzes 2; G154/93 nennt sie nicht). -/
  | kinderklausel
  deriving DecidableEq, Repr

inductive Ergebnis where
  /-- Art 5 ist nicht der Maßstab (keine Ehegatten, nicht privatrechtlich oder keine Unterscheidung). Nicht „zulässig“. -/
  | nichtBetroffen
  /-- Kein Verstoß gegen Art 5, aus dem `Grund`. -/
  | keinVerstoss (grund : Grund)
  /-- Die Rechte oder Pflichten unterscheiden sich, ohne dass Gleichheitssatz oder Kinderklausel tragen (Wortlaut). -/
  | verstoss
  /-- Nicht entschieden; nie wie „zulässig“ zu lesen. -/
  | offen
  deriving DecidableEq, Repr

/-- Ein Sachverhalt. -/
structure Sachverhalt where
  /-- Sind die Betroffenen Ehegatten (Tatsache)? -/
  ehegatten : Bool
  /-- Unterscheiden sich Rechte oder Pflichten der Ehegatten (Tatsache)? -/
  unterschiedlich : Bool
  /-- Rechte und Pflichten privatrechtlicher Art? -/
  privatrechtlich : Wertung := .offen
  /-- Ist die Differenzierung nach dem Gleichheitssatz (Art 7 Abs 1 B-VG) gerechtfertigt? Siehe `gleichheitssatzAus`. -/
  gleichheitssatz : Wertung := .offen
  /-- Trägt die Kinderklausel: ist die Maßnahme „im Interesse der Kinder notwendig“? -/
  kinderInteresse : Wertung := .offen
  deriving DecidableEq, Repr

/-- Aus dem Ergebnis von `BVG.Gleichheit.pruefe` die Wertung „Gleichheitssatz gewahrt“: `erlaubt` und feststehende Gleichbehandlung (keine Differenzierung,
    nicht vergleichbar) sind `ja`, `verboten` ist `nein`, alles andere (offen, Fremde, kein alleiniger Grund) bleibt `offen`. -/
def gleichheitssatzAus : BVG.Gleichheit.Ergebnis → Wertung
  | .erlaubt _ => .ja
  | .verboten _ => .nein
  | .nichtBetroffen .keineDifferenzierung => .ja
  | .nichtBetroffen .nichtVergleichbar => .ja
  | .nichtBetroffen _ => .offen
  | .offen _ => .offen

/-- Art 5 des 7. ZP. **Reihenfolge:** Keine Ehegatten, keine Unterscheidung oder nicht privatrechtlich (`nein`): `nichtBetroffen`. Ist der Gleichheitssatz gewahrt (`ja`): `keinVerstoss`
    (G227/92). Trägt die Kinderklausel (`ja`): `keinVerstoss` (G154/93). Sind beide verneint: `verstoss`. Sonst `offen`. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if s.ehegatten = false then .nichtBetroffen
  else if s.unterschiedlich = false then .nichtBetroffen
  else if s.privatrechtlich = .nein then .nichtBetroffen
  else if s.privatrechtlich = .offen then .offen
  else if s.gleichheitssatz = .ja then .keinVerstoss .gleichheitssatz
  else if s.kinderInteresse = .ja then .keinVerstoss .kinderklausel
  else if s.gleichheitssatz = .nein ∧ s.kinderInteresse = .nein then .verstoss
  else .offen

/-- Ein Beispielsachverhalt: Ehegatten, unterschiedliche Rechte, privatrechtlich. -/
def beispiel : Sachverhalt := { ehegatten := true, unterschiedlich := true, privatrechtlich := .ja }

theorem gleich_nichtBetroffen (s : Sachverhalt) (h : s.unterschiedlich = false) : pruefe s = .nichtBetroffen := by
  cases he : s.ehegatten <;> simp [pruefe, h, he]

/-- Ein `verstoss` gibt es nur, wenn weder der Gleichheitssatz noch die Kinderklausel tragen (beide `nein`). -/
theorem verstoss_nur_ohne_rechtfertigung (s : Sachverhalt) (h : pruefe s = .verstoss) :
    s.gleichheitssatz = .nein ∧ s.kinderInteresse = .nein := by
  obtain ⟨e, u, p, g, k⟩ := s
  cases e <;> cases u <;> cases p <;> cases g <;> cases k <;> simp_all [pruefe]

/-- Nicht-Leerheit. -/
example :
    pruefe { beispiel with gleichheitssatz := .ja } = .keinVerstoss .gleichheitssatz ∧
    pruefe { beispiel with kinderInteresse := .ja } = .keinVerstoss .kinderklausel ∧
    pruefe { beispiel with gleichheitssatz := .nein, kinderInteresse := .nein } = .verstoss ∧
    pruefe { beispiel with gleichheitssatz := .nein } = .offen ∧
    pruefe { beispiel with privatrechtlich := .offen } = .offen ∧
    pruefe { beispiel with privatrechtlich := .nein } = .nichtBetroffen ∧
    pruefe { beispiel with unterschiedlich := false } = .nichtBetroffen := by decide

/-- **Verbindung zum Gleichheitssatz:** Ergibt `BVG.Gleichheit.pruefe` ein `verboten`, ist die Wertung `nein` und, ohne tragende Kinderklausel, der Sachverhalt ein `verstoss`. -/
example : gleichheitssatzAus (.verboten .satz2) = .nein ∧ gleichheitssatzAus (.erlaubt .besondersSchwerwiegend) = .ja ∧
    gleichheitssatzAus (.offen .rechtfertigung) = .offen ∧ gleichheitssatzAus (.nichtBetroffen .keinStaatsbuerger) = .offen := by decide

/-- Die Ausgleichszahlung nach `EheG.Aufteilung.ausgleichszahlungAnB` kennt kein Geschlecht: dieselbe Zahl für die Ehegatten, gleich wer „A“ ist. -/
theorem ausgleich_gleiche_regel (zuA zuB : Int) (q : Nat) :
    EheG.Aufteilung.ausgleichszahlungAnB zuA zuB q = zuA - (zuA + zuB) * (q : Int) / 100 := rfl

/-- **Spiegelsatz mit Rundungsunterschied:** Vertauscht man A und B (Gegenquote `100 - q`), sind die beiden Zahlungen zusammen 0 oder 1 Cent. -/
theorem ausgleich_spiegel (zuA zuB : Int) (q : Nat) (hq : q ≤ 100) :
    EheG.Aufteilung.ausgleichszahlungAnB zuA zuB q + EheG.Aufteilung.ausgleichszahlungAnB zuB zuA (100 - q) = 0 ∨
    EheG.Aufteilung.ausgleichszahlungAnB zuA zuB q + EheG.Aufteilung.ausgleichszahlungAnB zuB zuA (100 - q) = 1 := by
  unfold EheG.Aufteilung.ausgleichszahlungAnB
  have h1 : ((100 - q : Nat) : Int) = 100 - (q : Int) := by omega
  rw [h1]
  have h2 : (zuB + zuA) = (zuA + zuB) := by omega
  rw [h2]
  have hab : (zuA + zuB) * (q : Int) + (zuA + zuB) * (100 - (q : Int)) = 100 * (zuA + zuB) := by
    rw [← Int.mul_add]; omega
  generalize (zuA + zuB) * (q : Int) = a at *
  generalize (zuA + zuB) * (100 - (q : Int)) = b at *
  omega

/-- Der Rundungsunterschied kommt vor: 1 Cent ungleich verteilt. -/
example : EheG.Aufteilung.ausgleichszahlungAnB 1 0 50 + EheG.Aufteilung.ausgleichszahlungAnB 0 1 50 = 1 := by decide

/-- Eheschließung: Die Regel für zwei Verlobte ist vertauschbar. -/
theorem ehefaehig_beide_gleich (a1 a2 : Nat) (e1 e2 : Bool) :
    (EheG.Ehefaehigkeit.ehefaehig a1 e1 && EheG.Ehefaehigkeit.ehefaehig a2 e2) =
      (EheG.Ehefaehigkeit.ehefaehig a2 e2 && EheG.Ehefaehigkeit.ehefaehig a1 e1) := by
  simp [Bool.and_comm]

/-- Eine Verfeinerung der Wertungen (Tatsachen gleich). -/
def Sachverhalt.Verfeinert (s s' : Sachverhalt) : Prop :=
  s.ehegatten = s'.ehegatten ∧ s.unterschiedlich = s'.unterschiedlich ∧ Wertung.Verfeinert s.privatrechtlich s'.privatrechtlich ∧
  Wertung.Verfeinert s.gleichheitssatz s'.gleichheitssatz ∧ Wertung.Verfeinert s.kinderInteresse s'.kinderInteresse

/-- Gleich bis auf den Grund: dasselbe Ergebnis, bei `nichtBetroffen` und `keinVerstoss` auch mit anderem Grund. -/
def Ergebnis.GleichBisAufGrund (e e' : Ergebnis) : Prop :=
  match e, e' with
  | .nichtBetroffen, .nichtBetroffen => True
  | .keinVerstoss _, .keinVerstoss _ => True
  | .verstoss, .verstoss => True
  | _, _ => False

/-- **Eine getroffene Entscheidung kippt nie** (bis auf den Grund eines „kein Verstoß“). -/
theorem pruefe_bestimmt_bleibt {s s' : Sachverhalt} (h : s.Verfeinert s') (hb : pruefe s ≠ .offen) :
    (pruefe s).GleichBisAufGrund (pruefe s') := by
  obtain ⟨e, u, p, g, k⟩ := s
  obtain ⟨e', u', p', g', k'⟩ := s'
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  simp only at h1 h2 h3 h4 h5
  subst h1 h2
  unfold Wertung.Verfeinert at h3 h4 h5
  cases e <;> cases u <;> cases p <;> cases p' <;> simp at h3 <;> cases g <;> cases g' <;> simp at h4 <;>
    cases k <;> cases k' <;> simp at h5 <;> simp_all [pruefe, Ergebnis.GleichBisAufGrund]

end AustrianLawLean.EMRK.Ehegatten
