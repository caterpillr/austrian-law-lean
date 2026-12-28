import AustrianLawLean.BgldRDG.Anerkennung

/-!
# Rettungsbeirat, Aufsicht und Behörden (§§ 11, 14 und 17 Bgld. RettungsG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 20001447. Dokumentnummern: § 11 (`LBG40026280`),
§ 14 (`LBG40026283`), § 17 (`LBG40026286`).

Zitate:
* **§ 14 Abs 3:** „Die Landesregierung hat, wenn eine Rettungsorganisation ihre Aufgaben vernachlässigt, dieser mittels Bescheid
  anzuordnen, die erforderlichen Maßnahmen zu treffen.“
* **§ 14 Abs 4:** „Die Landesregierung hat auf begründeten Antrag einer Gemeinde eine Prüfung der Tätigkeit der anerkannten
  Rettungsorganisation im Hinblick auf die mit dieser Gemeinde vereinbarte Übertragung der Erfüllung der Aufgaben des örtlichen
  Rettungsdienstes gemäß § 6 zu veranlassen.“
* **§ 17 Abs 2:** „Die in § 16 Abs. 1 bis 3 vorgesehenen Befugnisse, Personen zur Hilfeleistung, Beistellung von Sachen und Duldung
  der Benützung von Grundstücken und Baulichkeiten aufzufordern, können namens der Behörde, wenn kein Organ der Behörde anwesend ist,
  auch von dem den Einsatz leitenden Organ der anerkannten Rettungsorganisation nach Rücksprache mit der zuständigen Behörde
  wahrgenommen werden.“

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Juli 2024 (§ 21 Abs 1); davor geben die Funktionen mit `stichtag` `nichtGeregelt` oder `offen`.

## Befunde

* **Verweis in § 17 Abs 2:** Er nennt die Befugnisse „in § 16 Abs. 1 bis 3“ einschließlich der Duldung der Benützung von
  Grundstücken und Baulichkeiten; diese Duldung steht aber in § 16 Abs 4 (Abs 2 enthält Verbote). Das Modell führt die Duldung der
  Benützung als Befugnis des Einsatzleiters als `offen` (`duldung_verweis_offen`); für Abs 4 nennt § 16 Abs 4 selbst die
  Aufforderung des Leiters bei Gefahr in Verzug (siehe `BgldRDG/Pflichten`). Die Gegenlesart, dass die Aufzählung in § 17 Abs 2
  dem Zahlenverweis vorgeht (dann dürfte der Einsatzleiter auch zur Duldung auffordern), ist ebenso vertretbar.

## Rechtsprechung

Abfrage am 28. 12. 2026 (RIS, VfGH, VwGH, LVwG, OGH; Suchworte ‚Rettungsbeitrag‘, ‚Rettungsorganisation Anerkennung Burgenland‘,
‚Rettungsgesetz Burgenland Entschädigung‘): in diesen Suchen keine Entscheidung zu den hier modellierten Bestimmungen des Gesetzes 2024.

## Nicht modelliert

* § 11 Abs 1 (Aufgaben des Beirats), Abs 5 (Experten), Abs 6 (Geschäftsordnung durch Verordnung); die Verteilung der vier Sitze
  nach Abs 2 Z 3 (‚nach deren Stärkeverhältnis‘: kein Verfahren genannt).
* § 14 Abs 1 Satz 2 (Umfang der Prüfung), Abs 2 (Zweck des Einsichtsrechts).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 14 und 17 Bgld. RettungsG 2024 (Zusammensetzung des Rettungsbeirats, Aufsicht und Ersatzvornahme, Behörden) | `beirat_mindestens`, `duldung_verweis_offen`

namespace AustrianLawLean.BgldRDG.Beirat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BgldRDG.Anerkennung

/-! ## § 11 Abs 2 bis 4: Mitglieder -/

/-- Die festen Sitze nach § 11 Abs 2: Z 1 (Vorsitz), Z 2, Z 3 (vier), Z 4, Z 5 (drei Verbände), Z 6, Z 7 und Z 9 (zwei
    Krankenanstaltenträger). -/
def festeSitze : Nat := 1 + 1 + 4 + 1 + 3 + 1 + 1 + 2

/-- § 11 Abs 2: Mitgliederzahl bei `organisationen` anerkannten Rettungsorganisationen (Z 8, „je ein Vertreter“). Ob auch die
    Organisationen des besonderen Rettungsdienstes zählen, sagt Z 8 nicht: Die Zahl ist Eingabe. -/
def mitglieder (organisationen : Nat) : Nat := festeSitze + organisationen

/-- § 11 Abs 4: Für jedes Mitglied ist ein Ersatzmitglied zu bestellen. -/
def ersatzmitglieder (organisationen : Nat) : Nat := mitglieder organisationen

theorem beirat_mindestens (n : Nat) : 14 ≤ mitglieder n := by
  unfold mitglieder festeSitze
  omega

example : 14 ≤ mitglieder 3 := beirat_mindestens 3
example : mitglieder 3 = 17 := rfl
example : mitglieder 0 = 14 := rfl
example : ersatzmitglieder 3 = 17 := rfl

/-- § 11 Abs 3: Wer schlägt vor? Z 1 und 2 sind Mitglieder kraft Referatseinteilung, ab Z 3 auf Vorschlag. -/
def aufVorschlag (ziffer : Nat) : Bool := 3 ≤ ziffer && ziffer ≤ 9

example : aufVorschlag 1 = false := rfl
example : aufVorschlag 2 = false := rfl
example : aufVorschlag 3 = true := rfl
example : aufVorschlag 9 = true := rfl
example : aufVorschlag 10 = false := rfl

/-! ## § 14: Aufsicht -/

/-- § 14 Abs 1 Satz 2: Die Landesregierung „kann“ prüfen, anfordern und besichtigen, „sofern“ ein Vertrag nach § 6 Abs 1 oder § 7
    Abs 1 besteht. Ohne Vertrag besteht diese Befugnis nach Satz 2 nicht; die Aufsicht nach Satz 1 bleibt. -/
def pruefbefugnis (anerkannt vertragMitGemeindeOderLand : Bool) : Bool := anerkannt && vertragMitGemeindeOderLand

example : pruefbefugnis true false = false := rfl
example : pruefbefugnis true true = true := rfl

/-- § 14 Abs 3: Was die Landesregierung tun muss oder darf. -/
inductive Aufsichtsschritt
  /-- Keine Vernachlässigung: kein Auftrag. -/
  | keiner
  /-- Die erforderlichen Maßnahmen mit Bescheid anordnen (Pflicht). -/
  | anordnen
  /-- Die Organisation folgt nicht: Ersatzvornahme auf ihre Kosten und Gefahr möglich. -/
  | ersatzvornahmeMoeglich
  /-- Die Anordnung wurde befolgt. -/
  | erledigt
  | offen
  deriving DecidableEq, Repr

/-- Stand eines Aufsichtsverfahrens. `befolgt = none`: es gibt noch keine Anordnung. -/
def aufsichtsschritt (vernachlaessigt : Wertung) (befolgt : Option Wertung) : Aufsichtsschritt :=
  match vernachlaessigt with
  | .nein => .keiner
  | .offen => .offen
  | .ja => match befolgt with
    | none => .anordnen
    | some .ja => .erledigt
    | some .nein => .ersatzvornahmeMoeglich
    | some .offen => .offen

/-- Ohne vorherige Anordnung gibt es keine Ersatzvornahme. -/
theorem ersatzvornahme_nur_nach_anordnung (v : Wertung) : aufsichtsschritt v none ≠ .ersatzvornahmeMoeglich := by
  cases v <;> decide

example : aufsichtsschritt .ja none ≠ .ersatzvornahmeMoeglich := ersatzvornahme_nur_nach_anordnung .ja
example : aufsichtsschritt .ja none = .anordnen := rfl
example : aufsichtsschritt .ja (some .nein) = .ersatzvornahmeMoeglich := rfl
example : aufsichtsschritt .ja (some .ja) = .erledigt := rfl
example : aufsichtsschritt .ja (some .offen) = .offen := rfl
example : aufsichtsschritt .nein none = .keiner := rfl
example : aufsichtsschritt .offen none = .offen := rfl

/-- § 14 Abs 4: Die Landesregierung „hat“ auf begründeten Antrag der Gemeinde eine Prüfung zu veranlassen und das Ergebnis
    mitzuteilen. Ohne Begründung nennt das Gesetz keine Pflicht. Die Prüfung steht „im Hinblick auf die mit dieser Gemeinde
    vereinbarte Übertragung“ (`vertragNachParagraf6`). -/
def pruefungAufAntrag (antragDerGemeinde vertragNachParagraf6 : Bool) (begruendet : Wertung) : Wertung :=
  if antragDerGemeinde && vertragNachParagraf6 then begruendet else .nein

example : pruefungAufAntrag true true .ja = .ja := rfl
example : pruefungAufAntrag true true .offen = .offen := rfl
example : pruefungAufAntrag false true .ja = .nein := rfl
example : pruefungAufAntrag true false .ja = .nein := rfl

/-! ## § 17: Behörden und Einsatzleiter -/

inductive Bereich
  | oertlich
  | ueberoertlich
  | besonders
  deriving DecidableEq, Repr

inductive Behoerde
  | buergermeister
  | landesregierung
  deriving DecidableEq, Repr

/-- § 17 Abs 1, „soweit nichts anderes bestimmt ist“: örtlicher Dienst beim Bürgermeister, sonst bei der Landesregierung. -/
def behoerde : Bereich → Behoerde
  | .oertlich => .buergermeister
  | .ueberoertlich => .landesregierung
  | .besonders => .landesregierung

example : behoerde .oertlich = .buergermeister := rfl
example : behoerde .ueberoertlich = .landesregierung := rfl
example : behoerde .besonders = .landesregierung := rfl

/-- Die drei in § 17 Abs 2 genannten Aufforderungen. -/
inductive Aufforderung
  | hilfeleistung
  | beistellungVonSachen
  | duldungDerBenuetzung
  deriving DecidableEq, Repr

/-- § 17 Abs 2: Darf das einsatzleitende Organ der Organisation namens der Behörde auffordern? Nur ohne anwesendes Behördenorgan und
    nach Rücksprache. Bei der Duldung der Benützung ist der Verweis auf Abs 1 bis 3 unstimmig (siehe Befunde): `offen`. -/
def einsatzleiterDarf (stichtag : Datum) (a : Aufforderung) (organAnwesend ruecksprache : Bool) : Wertung :=
  if vorInkrafttreten stichtag then .offen
  else if organAnwesend || !ruecksprache then .nein
  else match a with
    | .hilfeleistung => .ja
    | .beistellungVonSachen => .ja
    | .duldungDerBenuetzung => .offen

theorem duldung_verweis_offen (s : Datum) (hs : vorInkrafttreten s = false) :
    einsatzleiterDarf s .duldungDerBenuetzung false true = .offen := by
  unfold einsatzleiterDarf
  simp [hs]

example : einsatzleiterDarf ⟨2025, 3, 1⟩ .duldungDerBenuetzung false true = .offen := duldung_verweis_offen _ (by decide +kernel)
example : einsatzleiterDarf ⟨2025, 3, 1⟩ .hilfeleistung false true = .ja := by decide +kernel
example : einsatzleiterDarf ⟨2025, 3, 1⟩ .beistellungVonSachen false true = .ja := by decide +kernel
example : einsatzleiterDarf ⟨2025, 3, 1⟩ .hilfeleistung true true = .nein := by decide +kernel
example : einsatzleiterDarf ⟨2025, 3, 1⟩ .hilfeleistung false false = .nein := by decide +kernel
example : einsatzleiterDarf ⟨2024, 6, 30⟩ .hilfeleistung false true = .offen := by decide +kernel

end AustrianLawLean.BgldRDG.Beirat
