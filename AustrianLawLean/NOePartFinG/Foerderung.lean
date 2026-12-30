/-!
# NÖ Parteienfinanzierungsgesetz 2012: Förderung der politischen Parteien

Keine Rechtsauskunft. Siehe README.

Fassung: § 2 (`LNO40000064`), § 3 (`LNO40000065`), § 4 (`LNO40000066`); Gesetzesnummer 20000010; geltende Fassung am 30. Dezember 2026.

## Geltungsbeginn

Die §§ 2 bis 4 gelten seit 1. Juli 2012 (Inkrafttreten nach § 9). Die Beträge sind die Grundbeträge
‚zum 1. Juli 2012‘. Nach § 6 erhöhen sie sich wie das Gehalt eines Beamten der Dienstklasse VII,
Gehaltsstufe 1. Die erhöhten Beträge stehen nicht im Gesetz; die Funktionen rechnen nur die Grundbeträge
und geben keine Valorisierung aus.

## Rechtsprechung

Suche im RIS nach dem Titel ‚NÖ Parteienfinanzierungsgesetz‘ (Vwgh, Lvwg, Vfgh): keine Entscheidung.
Die Suche nach einzelnen Paragraphen ist nicht gemacht. Keine Rechtssatzaussage ist in dieses Modul übernommen.

## Befunde

* Eine wahlwerbende Partei (§ 2 Z 2) bekommt nach § 4 Abs 2 den Betrag je gültiger Stimme nur, wenn sie
  mehr als zwei Prozent der abgegebenen gültigen Stimmen erreicht und in mindestens 15 Wahlkreisen einen
  gültigen Wahlvorschlag eingereicht hat (`wahlwerbendGilt`, `wahlwerbendeFoerderung`).
* Die Schwelle ist ‚mehr als 2 %‘: Bei genau zwei Prozent ist die Antwort `nein` (Beispiel unten).
* Der Anteil einer Landtagspartei am Jahresbetrag (§ 3 Abs 1) ist höchstens der Jahresbetrag
  (`anteil_hoechstens_jahresbetrag`). Das Gesetz rundet nicht; ergibt sich kein ganzer Cent-Betrag,
  ist das Ergebnis `nichtGanzzahlig`.

## Annahmen

* Die Stimmen sind die bei der jeweils letzten Landtagswahl erreichten gültigen Stimmen; die Summe
  ‚gültige Stimmen aller Landtagsparteien‘ ist eine Eingabe.
* ‚Abgegebene gültige Stimmen‘ im Sinne des § 2 Z 2 ist die Summe aller gültigen Stimmen der Wahl.
* Der Prüfbericht nach § 4 Abs 1 ist eine Tatsache (Eingabe, ob er vorliegt und ob er bestätigt, dass die
  Mittel ausschließlich für Wahlwerbung verwendet wurden). Die Prüfung selbst ist nicht modelliert.
* Die Frist des § 4 Abs 1 (sechs Monate ab dem Tag der Landtagswahl) ist als Eingabe ‚Antrag rechtzeitig‘
  geführt; die Frist selbst wird nicht gerechnet.
* Lesart: § 4 gilt für jede Partei, die § 2 Z 2 erfüllt, auch wenn sie im Landtag vertreten ist (der Wortlaut
  schließt das nicht aus). Die Gegenlesart (nur Parteien außerhalb des Landtags) ist nicht entschieden: offen.
* Die Stimmen je Wahlkreis gehen nicht ein; nur die Zahl der Wahlkreise mit gültigem Wahlvorschlag.

## Nicht modelliert

* § 2 Z 1 (im Landtag vertretene Parteien): als Voraussetzung von § 3 nicht eigens geprüft.
* § 3 Abs 2 (Verteilung des Organisationsbeitrags von 116 432,14 Euro): das Gesetz sagt nicht, wie er auf die
  Parteien verteilt wird; nicht gerechnet.
* § 3 Abs 3 bis 5 (Beginn und Ende der Förderung nach Quartalen, Vierteljahreszahlungen, Ausgleich): nicht modelliert.
* § 4 Abs 1 (Antragsfrist von sechs Monaten): Frist in Monaten, Zählweise und Verschiebung nicht gerechnet.
* § 4 Abs 3 (einmalige Zahlung innerhalb von drei Monaten): nicht modelliert.
* § 5 Abs 1 (Kontrolle durch Wirtschaftsprüfer): Pflicht ohne Betragsregel.
* § 5 Abs 2 (Einstellung bei Auflösung, Weitergewährung an Rechtsnachfolger im bisherigen Umfang, Stimmenschlüssel
  bei Vereinigung): nicht gerechnet; ändert den Betrag nach § 3, die Funktionen gelten nur für eine Partei ohne Nachfolge.
* § 6 (Valorisierung): siehe ‚Geltungsbeginn‘.
* § 7 und § 8 (Spenden, Sponsoring und Inserate): verweisen auf § 6 und § 7 des Bundesgesetzes über die
  Finanzierung politischer Parteien (BGBl. I Nr. 56/2012); dort nicht Gegenstand dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOePartFinG

/-- Ergebnis der letzten Landtagswahl für eine wahlwerbende Partei (§ 2 Z 2). Alle Felder sind
Tatsachen (Eingaben). -/
structure Wahlergebnis where
  /-- gültige Stimmen der Partei -/
  stimmenPartei : Nat
  /-- abgegebene gültige Stimmen insgesamt -/
  stimmenGesamt : Nat
  /-- Wahlkreise, in denen die Partei einen gültigen Wahlvorschlag eingereicht hat -/
  wahlkreise : Nat
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 2 Z 2. -/
inductive Gilt where
  | ja
  | nein
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 2 Z 2 (`LNO40000064`): wahlwerbende Partei, wenn sie „mehr als 2 %“ der abgegebenen gültigen
Stimmen erreicht (also `100 · Partei > 2 · Gesamt`) und in „mindestens 15 Wahlkreisen“ einen gültigen
Wahlvorschlag eingereicht hat (`15 ≤ Wahlkreise`). Mehr Stimmen der Partei als gültige Stimmen insgesamt
ist unmöglich. -/
def wahlwerbendGilt (e : Wahlergebnis) : Gilt :=
  if e.stimmenGesamt < e.stimmenPartei then .unmoeglich
  else if 2 * e.stimmenGesamt < 100 * e.stimmenPartei ∧ 15 ≤ e.wahlkreise then .ja
  else .nein

/-- Ergebnis der Förderung nach § 4 (Wahlwerbung). -/
inductive Ergebnis where
  | betrag (cent : Nat)
  | keinAnspruch
  | antragVerspaetet
  | antragUnvollstaendig
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 4 Abs 2 (`LNO40000066`): „€ 5,43“ je gültiger Stimme, zum 1. Juli 2012, in Cent. -/
def stimmenBetragCent : Nat := 543

/-- § 4 Abs 1 und 2: Anspruch nur, wenn § 2 Z 2 erfüllt ist (`.ja`). Der Antrag muss „innerhalb von 6 Monaten
ab dem Tag der Landtagswahl“ gestellt sein (Eingabe `antragRechtzeitig`; sonst Anspruchsverlust). Dem Antrag
liegt ein Prüfbericht bei, der bestätigt, dass die Mittel ausschließlich für Wahlwerbung verwendet wurden
(Eingabe `pruefberichtBestaetigt`); fehlt er, ist der Antrag unvollständig, nicht abgewiesen. Der Betrag ist der
Grundbetrag zum 1. Juli 2012 (ohne Valorisierung). -/
def wahlwerbendeFoerderung (e : Wahlergebnis) (pruefberichtBestaetigt antragRechtzeitig : Bool) : Ergebnis :=
  match wahlwerbendGilt e with
  | .unmoeglich => .unmoeglich
  | .nein => .keinAnspruch
  | .ja =>
    if !antragRechtzeitig then .antragVerspaetet
    else if pruefberichtBestaetigt then .betrag (stimmenBetragCent * e.stimmenPartei)
    else .antragUnvollstaendig

/-- § 3 Abs 1 Satz 1 (`LNO40000065`): „€ 11,16 zum 1. Juli 2012 je Wahlberechtigten“, in Cent,
als Jahresbetrag der Förderung für die Landtagsparteien. -/
def jahresbetragCent (wahlberechtigte : Nat) : Nat := 1116 * wahlberechtigte

/-- Anteil einer Landtagspartei am Jahresbetrag. -/
inductive Anteil where
  | cent (n : Nat)
  | nichtGanzzahlig
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Satz 2 (`LNO40000065`): Jede Partei erhält den Anteil einer gültigen Stimme am Jahresbetrag,
also `Jahresbetrag · Stimmen / Summe`. Das Gesetz rundet nicht: Ergibt sich kein ganzer Cent-Betrag,
ist das Ergebnis `nichtGanzzahlig` (Rundung nicht geregelt, nicht gerundet). Die Summe ist die Zahl
der gültigen Stimmen aller Landtagsparteien; mehr Stimmen der Partei als die Summe ist unmöglich. -/
def anteilCent (gesamtbetrag stimmen summe : Nat) : Anteil :=
  if summe = 0 ∨ summe < stimmen then .unmoeglich
  else if (gesamtbetrag * stimmen) % summe = 0 then .cent (gesamtbetrag * stimmen / summe)
  else .nichtGanzzahlig

/-- Der Anteil einer Partei ist höchstens der Jahresbetrag, wenn ihre Stimmen höchstens die Summe sind. -/
theorem anteil_hoechstens_jahresbetrag (j s t n : Nat) (h : anteilCent j s t = .cent n) :
    n ≤ j := by
  unfold anteilCent at h
  split at h
  · contradiction
  · rename_i h0
    split at h
    · injection h with hn
      subst hn
      have hs : s ≤ t := by omega
      have hm : j * s ≤ t * j := by
        rw [Nat.mul_comm t j]
        exact Nat.mul_le_mul_left j hs
      exact Nat.div_le_of_le_mul hm
    · contradiction

/-- Eine wahlwerbende Partei mit mehr als zwei Prozent und mindestens 15 Wahlkreisen gilt. -/
theorem wahlwerbendGilt_ja_ok (e : Wahlergebnis)
    (h1 : e.stimmenPartei ≤ e.stimmenGesamt)
    (h2 : 2 * e.stimmenGesamt < 100 * e.stimmenPartei) (h3 : 15 ≤ e.wahlkreise) :
    wahlwerbendGilt e = .ja := by
  unfold wahlwerbendGilt
  have hn : ¬ (e.stimmenGesamt < e.stimmenPartei) := by omega
  have hj : 2 * e.stimmenGesamt < 100 * e.stimmenPartei ∧ 15 ≤ e.wahlkreise := ⟨h2, h3⟩
  simp [hn, hj]

example : wahlwerbendGilt ⟨2000, 100000, 15⟩ = .nein := by decide
example : wahlwerbendGilt ⟨2001, 100000, 15⟩ = .ja := by decide
example : wahlwerbendGilt ⟨3000, 100000, 14⟩ = .nein := by decide
example : wahlwerbendGilt ⟨100001, 100000, 15⟩ = .unmoeglich := by decide
example : wahlwerbendeFoerderung ⟨3000, 100000, 15⟩ true true = .betrag 1629000 := by decide
example : wahlwerbendeFoerderung ⟨3000, 100000, 15⟩ false true = .antragUnvollstaendig := by decide
example : wahlwerbendeFoerderung ⟨3000, 100000, 15⟩ true false = .antragVerspaetet := by decide
example : wahlwerbendeFoerderung ⟨2000, 100000, 15⟩ true true = .keinAnspruch := by decide
example : jahresbetragCent 100000 = 111600000 := by decide
example : anteilCent 111600000 3000 100000 = .cent 3348000 := by decide
example : anteilCent 1116000 1 7 = .nichtGanzzahlig := by decide
example : anteilCent 1116000 300 1000 = .cent 334800 := by decide
example : anteilCent 100 5 3 = .unmoeglich := by decide

end AustrianLawLean.NOePartFinG
