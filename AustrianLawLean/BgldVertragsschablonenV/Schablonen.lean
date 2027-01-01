import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Vertragsschablonen für Leitungsorgane (§§ 3 und 4 der Verordnung zum Stellenbesetzungsgesetz)

Quelle: RIS, Landesrecht Burgenland, Vertragsschablonen gemäß dem Burgenländischen Stellenbesetzungsgesetz, Gesetzesnummer
`20001259`, Stand 1. Jänner 2027 (Abruf 31. Dezember 2026 und 1. Jänner 2027). § 3 in der Fassung LGBl. Nr. 11/2026 (seit 28. 1. 2026);
davor `LBG40022906` (21. 10. 2020 bis 27. 1. 2026) und `LBG40022197` (6. 2. bis 20. 10. 2020).

Fassung: § 1 (`LBG40022195`), § 2 (`LBG40022196`), § 3 (`LBG40029095`), § 4 (`LBG40022198`), § 5 (`LBG40029096`). Gesetzesnummer `20001259`.

Die Verordnung sagt, was in einem Anstellungsvertrag vereinbart werden darf oder muss. Ein `ja` heißt immer nur: Diese Grenze der
Schablone ist eingehalten, nicht, dass der Vertrag im Ganzen zulässig ist. Wer unter die Verordnung fällt (§ 1), ist derselbe Kreis
wie beim Gesetz (`StBesG.Geltungsbereich.bgldGeltung`). Beträge (Monatshöchstbezug nach dem BezBegrBVG, Jahresbruttogehalt) sind
Eingaben in Cent.

@nicht-modelliert 20001259/p1@LBG40022195: Geltungsbereich, gleichlautend mit § 1 des Gesetzes; siehe `StBesG.Geltungsbereich`.
@nicht-modelliert 20001259/p2@LBG40022196: Pflichten der bestellenden Organe; Angemessenheit, Schriftform und Verbot von Nebenabreden.
@nicht-modelliert 20001259/p3@LBG40029095/z2: Aufgaben und Grundlagen der Tätigkeit; Vertragsinhalt.
@nicht-modelliert 20001259/p3@LBG40029095/z3: Pflicht zu Mehrarbeit und Reisen; Vertragsinhalt.
@nicht-modelliert 20001259/p3@LBG40029095/z5: Dienstkraftwagen nach Betriebsnotwendigkeit; Wertung.
@nicht-modelliert 20001259/p3@LBG40029095/z7: Aufwandersatz nach Branchenüblichkeit; Wertung.
@nicht-modelliert 20001259/p3@LBG40029095/z8: Änderung des Dienstortes; Vertragsinhalt.
@nicht-modelliert 20001259/p3@LBG40029095/z9: Organfunktionen in Konzerngesellschaften; Vertragsinhalt.
@nicht-modelliert 20001259/p3@LBG40029095/z10: Zustimmung zu Beteiligungen, Untersagung von Nebenbeschäftigungen; Vertragsinhalt mit Wertung.
@nicht-modelliert 20001259/p3@LBG40029095/z11: Diensterfindungen; Vertragsinhalt.
@nicht-modelliert 20001259/p3@LBG40029095/z15: Meldepflichten; Vertragsinhalt.
@nicht-modelliert 20001259/p3@LBG40029095/z16: Verschwiegenheit; Vertragsinhalt.
@nicht-modelliert 20001259/p3@LBG40029095/z17: Konkurrenzklausel; Wertung.
@nicht-modelliert 20001259/p3@LBG40029095/z18: Subsidiäre Geltung von ABGB und AngG; Vertragsinhalt.
@nicht-modelliert 20001259/p3@LBG40029095/z19: Sonstige Regelungen bei Besonderheit der Unternehmung; Wertung.
@nicht-modelliert 20001259/p4@LBG40022198/abs1/satz1: Rahmensatz zur Abschließung der zulässigen Pensionsregelungen; die Ziffern sind einzeln behandelt, die Ausschließlichkeit selbst wird nicht geprüft.
@nicht-modelliert 20001259/p4@LBG40022198/abs1/z2: Vorsorgeformen (Pensionskasse oder Versicherung ohne Rückkaufsrecht); Vertragsinhalt.
@nicht-modelliert 20001259/p4@LBG40022198/abs1/z5: Anrechnung anderer Pensionen und Erwerbseinkünfte; Beträge fremder Zusagen.
@nicht-modelliert 20001259/p4@LBG40022198/abs2: Hinwirken auf die Änderung bestehender Pensionsvereinbarungen; Bemühenspflicht.
@nicht-modelliert 20001259/p5@LBG40029096: Inkrafttreten; nur als Tage in `schabloneSeit` und `seitOktober2020`.

Nicht modelliert ist auch die Aliquotierung des 13. und 14. Teilbetrags (§ 3 Z 4): Der Text nennt keine Rechenart.
@nicht-modelliert 20001259/p3@LBG40029095/t1: Einleitung: ausschließlich Vertragselemente nach den Ziffern.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Funktionen, die eine Vertragsklausel prüfen, nehmen den Tag des Vertragsabschlusses (`kuendigungsEnde` und `urlaubVerjaehrtNach`
rechnen nur den Inhalt der Klausel). Die Verordnung gilt seit dem 6. 2. 2020 (Tag nach der Kundmachung laut RIS;
davor LGBl. Nr. 24/1999, nicht gelesen): davor `offen`. § 3 Z 4 und Z 6 gelten in der modellierten Form seit 21. 10. 2020
(§ 5 Abs 3): davor `offen`. Die Änderungen durch LGBl. Nr. 11/2026 betreffen von den modellierten Regeln keine.

## Rechtsprechung

Die Suche nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh; RIS, Stand 31. 12. 2026) ergab keinen Rechtssatz.

## Befunde

* Der Urlaub darf höchstens 36 Werktage im Jahr betragen; die Verjährung ist so zu vereinbaren, dass er zwei Jahre nach Ende des
  Jahres, in dem er entstanden ist, verfällt (`urlaubVerjaehrtNach`).
* Die Kündigung aus einem anderen wichtigen Grund braucht ein halbes Jahr Vorlauf zum Quartalsende: Eine Kündigung am 1. Juli wirkt
  erst zum 31. März des Folgejahres (`kuendigungsEnde`).
* Fällt der Vertrag unter das BMSVG, darf keine Abfertigung vereinbart werden, auch nicht als Übernahme aus einem alten Vertrag
  (Lesart: lit c geht lit b vor).

## Modell

Dauern in Monaten, Beträge in Cent. „Das Jahresbruttogehalt“ ist ohne erfolgsabhängige Prämien und Sachzuwendungen.
-/

-- Modultabelle: §§ 3 und 4 der Burgenländischen Vertragsschablonen | `abfertigung_bmsvg`, `befristung_le_60`

namespace AustrianLawLean.BgldVertragsschablonenV.Schablonen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Verordnung gilt für Verträge, die seit dem 6. 2. 2020 geschlossen werden. -/
def schabloneSeit (abschluss : Datum) : Bool := Datum.le ⟨2020, 2, 6⟩ abschluss

/-- § 3 Z 4 und 6 in der modellierten Form seit 21. 10. 2020 (§ 5 Abs 3). -/
def seitOktober2020 (abschluss : Datum) : Bool := Datum.le ⟨2020, 10, 21⟩ abschluss

/-- Eine Grenze, die ab dem Stichtag `gilt` geprüft wird. -/
def grenze (gilt eingehalten : Bool) : Wertung :=
  if !gilt then offen else if eingehalten then ja else nein

/-- § 3 Z 1: Das Anstellungsverhältnis ist zu befristen; die Frist darf eine gesetzlich festgelegte Funktionsperiode
(`periode`, Monate) nicht überschreiten und längstens fünf Jahre betragen.
@key 20001259/p3@LBG40029095/z1 -/
def befristungGewahrt (abschluss : Datum) (periode : Option Nat) (fristMonate : Nat) : Wertung :=
  grenze (schabloneSeit abschluss) (decide (fristMonate ≤ 60) && periode.all (fun p => decide (fristMonate ≤ p)))

/-- Eine eingehaltene Befristung ist nie länger als 60 Monate. -/
theorem befristung_le_60 (d : Datum) (p : Option Nat) (n : Nat) (h : befristungGewahrt d p n = ja) : n ≤ 60 := by
  unfold befristungGewahrt grenze at h
  cases hd : schabloneSeit d <;> simp [hd] at h
  exact h.1

/-- **Beispiel:** 60 Monate gehen, 61 nicht; bei einer Funktionsperiode von 48 Monaten sind 49 zu viel. -/
theorem bgldvertragsschablonenv_beispiel_befristung :
    befristungGewahrt ⟨2026, 3, 2⟩ none 60 = ja ∧ befristungGewahrt ⟨2026, 3, 2⟩ none 61 = nein ∧
      befristungGewahrt ⟨2026, 3, 2⟩ (some 48) 49 = nein ∧ befristungGewahrt ⟨2026, 3, 2⟩ (some 48) 48 = ja ∧
      befristungGewahrt ⟨2020, 2, 5⟩ none 12 = offen ∧ befristungGewahrt ⟨2020, 2, 6⟩ none 12 = ja := by
  decide

/-- § 3 Z 1 lit b: frühestes Vertragsende, wenn die Unternehmung aus einem anderen wichtigen Grund ‚unter Einhaltung einer
halbjährigen Frist zum Ende eines Kalendervierteljahres‘ kündigt und die Kündigung am Tag `zugang` zugeht. Das Ende ist der erste
Quartalsletzte, der mindestens sechs Monate nach dem Zugang liegt. Es ist das Ende des Vertrags, kein Fristende, das sich auf
einen Werktag verschiebt (Lesart). -/
def kuendigungsEnde (zugang : Datum) : Datum :=
  if zugang.monat ≤ 3 then ⟨zugang.jahr, 9, 30⟩
  else if zugang.monat ≤ 6 then ⟨zugang.jahr, 12, 31⟩
  else if zugang.monat ≤ 9 then ⟨zugang.jahr + 1, 3, 31⟩
  else ⟨zugang.jahr + 1, 6, 30⟩

/-- Der Monat des Endes ist immer ein Quartalsmonat (März, Juni, September, Dezember); der Tag ist nicht Teil dieses Satzes. -/
theorem kuendigungsEnde_quartal (d : Datum) :
    (kuendigungsEnde d).monat = 3 ∨ (kuendigungsEnde d).monat = 6 ∨ (kuendigungsEnde d).monat = 9 ∨
      (kuendigungsEnde d).monat = 12 := by
  unfold kuendigungsEnde
  repeat' split
  all_goals simp

/-- **Beispiel:** Zugang am 30. Juni wirkt zum 31. Dezember, Zugang am 1. Juli erst zum 31. März des Folgejahres. -/
theorem bgldvertragsschablonenv_beispiel_kuendigung :
    kuendigungsEnde ⟨2027, 6, 30⟩ = ⟨2027, 12, 31⟩ ∧ kuendigungsEnde ⟨2027, 7, 1⟩ = ⟨2028, 3, 31⟩ ∧
      kuendigungsEnde ⟨2027, 3, 31⟩ = ⟨2027, 9, 30⟩ ∧ kuendigungsEnde ⟨2027, 12, 31⟩ = ⟨2028, 6, 30⟩ ∧
      kuendigungsEnde ⟨2028, 2, 29⟩ = ⟨2028, 9, 30⟩ := by
  decide

/-- § 3 Z 4: Das monatliche Grundgehalt darf den Monatshöchstbezug nach § 1 Abs 1 Z 1 BezBegrBVG (`hoechstCent`, Eingabe) nicht
übersteigen. Die übrigen Regeln der Z 4 (Indexierung, 14 Teilbeträge, variable Bezüge, Sachzuwendungen) sind nicht modelliert.
@key 20001259/p3@LBG40029095/z4 -/
def grundgehaltGewahrt (abschluss : Datum) (monatlichCent : Nat) (hoechstCent : Option Nat) : Wertung :=
  match hoechstCent with
  | none => offen
  | some h => grenze (seitOktober2020 abschluss) (decide (monatlichCent ≤ h))

/-- **Beispiel:** Am Höchstbezug zulässig, ein Cent darüber nicht; ohne Betrag und vor dem 21. 10. 2020 offen. -/
theorem beispiel_grundgehalt :
    grundgehaltGewahrt ⟨2026, 3, 2⟩ 1000000 (some 1000000) = ja ∧ grundgehaltGewahrt ⟨2026, 3, 2⟩ 1000001 (some 1000000) = nein ∧
      grundgehaltGewahrt ⟨2026, 3, 2⟩ 1 none = offen ∧ grundgehaltGewahrt ⟨2020, 10, 20⟩ 1 (some 2) = offen ∧
      grundgehaltGewahrt ⟨2020, 10, 21⟩ 1 (some 2) = ja := by
  decide

/-- Versicherungsfall der Unfallversicherung nach § 3 Z 6. -/
inductive Fall where
  | tod
  | invaliditaet
  deriving DecidableEq, Repr

/-- § 3 Z 6: Unfallversicherung höchstens in der Höhe eines Jahresbruttogehalts (Tod) und zweier Jahresbruttogehälter (dauernde
Invalidität).
@key 20001259/p3@LBG40029095/z6 -/
def unfallsummeGewahrt (abschluss : Datum) (fall : Fall) (summeCent jahresbruttoCent : Nat) : Wertung :=
  grenze (seitOktober2020 abschluss)
    (decide (summeCent ≤ (match fall with | .tod => 1 | .invaliditaet => 2) * jahresbruttoCent))

/-- **Beispiel:** Bei 100 000 Euro Jahresgehalt sind 100 000 für den Tod und 200 000 für Invalidität die Höchstsummen. -/
theorem beispiel_unfall :
    unfallsummeGewahrt ⟨2026, 3, 2⟩ .tod 10000000 10000000 = ja ∧ unfallsummeGewahrt ⟨2026, 3, 2⟩ .tod 10000001 10000000 = nein ∧
      unfallsummeGewahrt ⟨2026, 3, 2⟩ .invaliditaet 20000000 10000000 = ja ∧
      unfallsummeGewahrt ⟨2026, 3, 2⟩ .invaliditaet 20000001 10000000 = nein := by
  decide

/-- § 3 Z 12: Es darf ein Urlaub bis zu 36 Werktagen im Jahr vereinbart werden.
@key 20001259/p3@LBG40029095/z12 -/
def urlaubGewahrt (abschluss : Datum) (werktage : Nat) : Wertung :=
  grenze (schabloneSeit abschluss) (decide (werktage ≤ 36))

/-- **Beispiel:** 36 Werktage gehen, 37 nicht. -/
theorem bgldvertragsschablonenv_beispiel_urlaub : urlaubGewahrt ⟨2026, 3, 2⟩ 36 = ja ∧ urlaubGewahrt ⟨2026, 3, 2⟩ 37 = nein := by
  decide

/-- § 3 Z 12: letzter Tag, an dem ein im Jahr `jahr` entstandener Urlaubsanspruch nach der zu vereinbarenden Klausel noch besteht:
zwei Jahre ab dem Ende dieses Jahres. Die Klausel wirkt im Vertrag, nicht kraft Verordnung.
@key 20001259/p3@LBG40029095/z12 -/
def urlaubVerjaehrtNach (jahr : Nat) : Datum := ⟨jahr + 2, 12, 31⟩

/-- **Beispiel:** Urlaub aus 2027 besteht noch am 31. 12. 2029. -/
theorem beispiel_urlaub_verjaehrung : urlaubVerjaehrtNach 2027 = ⟨2029, 12, 31⟩ := by
  decide

/-- § 3 Z 13: Entgeltfortzahlung bei Krankheit, Arbeitsunfall oder Berufskrankheit höchstens sechs Monate.
@key 20001259/p3@LBG40029095/z13 -/
def fortzahlungGewahrt (abschluss : Datum) (monate : Nat) : Wertung :=
  grenze (schabloneSeit abschluss) (decide (monate ≤ 6))

/-- **Beispiel:** Sechs Monate gehen, sieben nicht. -/
theorem beispiel_fortzahlung : fortzahlungGewahrt ⟨2026, 3, 2⟩ 6 = ja ∧ fortzahlungGewahrt ⟨2026, 3, 2⟩ 7 = nein := by
  decide

/-- § 3 Z 14: Abfertigung. Bei Anwendung des BMSVG ist eine Vereinbarung unzulässig (lit c). Sonst höchstens wie nach dem
Angestelltengesetz (`hoechstCent`, Eingabe; lit a), außer eine Regelung aus einem vor dem 6. 2. 2020 geschlossenen Vertrag wird bei
einer Weiterbestellung übernommen (`uebernahmeAlt`; lit b). `uebernahmeAlt` heißt: Es ist eine Weiterbestellung, und `vereinbartCent`
ist genau die übernommene alte Regelung.
@key 20001259/p3@LBG40029095/z14 -/
def abfertigungGewahrt (abschluss : Datum) (bmsvg uebernahmeAlt : Bool) (vereinbartCent hoechstCent : Nat) : Wertung :=
  grenze (schabloneSeit abschluss)
    (if bmsvg then vereinbartCent == 0 else uebernahmeAlt || decide (vereinbartCent ≤ hoechstCent))

/-- Unter dem BMSVG ist jede Abfertigung über null ausgeschlossen. -/
theorem abfertigung_bmsvg (d : Datum) (u : Bool) (v h : Nat) (hd : schabloneSeit d = true) (hv : 0 < v) :
    abfertigungGewahrt d true u v h = nein := by
  have : (v == 0) = false := by simp; omega
  simp [abfertigungGewahrt, grenze, hd, this]

/-- **Beispiel:** Ohne BMSVG geht das Höchstmaß, mehr nur als Übernahme aus einem alten Vertrag. -/
theorem bgldvertragsschablonenv_beispiel_abfertigung :
    abfertigungGewahrt ⟨2026, 3, 2⟩ false false 100 100 = ja ∧ abfertigungGewahrt ⟨2026, 3, 2⟩ false false 101 100 = nein ∧
      abfertigungGewahrt ⟨2026, 3, 2⟩ false true 101 100 = ja ∧ abfertigungGewahrt ⟨2026, 3, 2⟩ true true 1 100 = nein := by
  decide

/-- § 4 Abs 1 Z 3: Bei erstmaliger Bestellung ist zu vereinbaren, dass die Anwartschaft erst nach Ablauf von fünf Jahren
unverfallbar wird. Vereinbart ist eine Wartefrist von `monate`. Für Wiederbestellungen sagt Z 3 nichts: `offen`.
@key 20001259/p4@LBG40022198/abs1/z3 -/
def wartefristGewahrt (abschluss : Datum) (erstmalig : Bool) (monate : Nat) : Wertung :=
  if !erstmalig then offen else grenze (schabloneSeit abschluss) (decide (60 ≤ monate))

/-- **Beispiel:** 60 Monate genügen, 59 nicht. -/
theorem beispiel_wartefrist :
    wartefristGewahrt ⟨2026, 3, 2⟩ true 60 = ja ∧ wartefristGewahrt ⟨2026, 3, 2⟩ true 59 = nein ∧
      wartefristGewahrt ⟨2026, 3, 2⟩ false 12 = offen := by
  decide

/-- § 4 Abs 1 Z 4: Pensionskassenbeitrag und Versicherungsprämie zur freiwilligen Vorsorge dürfen zusammen 10 % des
Jahresbruttogehalts nicht überschreiten.
@key 20001259/p4@LBG40022198/abs1/z4 -/
def pensionsbeitragGewahrt (abschluss : Datum) (pensionskasseCent praemieCent jahresbruttoCent : Nat) : Wertung :=
  grenze (schabloneSeit abschluss) (decide (10 * (pensionskasseCent + praemieCent) ≤ jahresbruttoCent))

/-- **Beispiel:** Je 5 % in Kasse und Versicherung sind das Höchstmaß; ein Cent mehr ist zu viel. -/
theorem beispiel_pensionsbeitrag :
    pensionsbeitragGewahrt ⟨2026, 3, 2⟩ 500000 500000 10000000 = ja ∧
      pensionsbeitragGewahrt ⟨2026, 3, 2⟩ 500000 500001 10000000 = nein := by
  decide

/-- § 4 Abs 1 Z 1: Die freiwillige Pensionsvorsorge darf nur Alters-, Invaliditäts- und Hinterbliebenenversorgung enthalten, und ein
Leistungsanfall ist an den Anfall der gesetzlichen Pension zu knüpfen.
@key 20001259/p4@LBG40022198/abs1/z1 -/
def risikenGewahrt (abschluss : Datum) (nurAlterInvaliditaetHinterbliebene anGesetzlichePensionGeknuepft : Bool) : Wertung :=
  grenze (schabloneSeit abschluss) (nurAlterInvaliditaetHinterbliebene && anGesetzlichePensionGeknuepft)

/-- **Beispiel:** Beides ist nötig. -/
theorem beispiel_risiken :
    risikenGewahrt ⟨2026, 3, 2⟩ true true = ja ∧ risikenGewahrt ⟨2026, 3, 2⟩ true false = nein ∧
      risikenGewahrt ⟨2026, 3, 2⟩ false true = nein := by
  decide

end AustrianLawLean.BgldVertragsschablonenV.Schablonen
