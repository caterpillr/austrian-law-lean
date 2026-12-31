import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Sozialunterstützungsverordnung-Wohnen (§§ 1 bis 5 SUV-Wohnen, Gesetzesnummer 20001294)

Fassung: RIS, Landesrecht Salzburg, Sozialunterstützungsverordnung-Wohnen (Gesetzesnummer `20001294`), Stand 31. Dezember 2026.
Die Tabelle des § 1 Abs 2 gilt in der aktuellen Fassung ab dem Bedarfsmonat Jänner 2023 (LGBl Nr 4/2023, § 7 Abs 2); die frühere
(LGBl Nr 46/2022, ab Juli 2022) ist nicht modelliert.

Fassung: § 1 (`LSB40026980`), § 2 (`LSB40024575`), § 3 (`LSB40024576`), § 4 (`LSB40024577`), § 5 (`LSB40024578`), § 7 (`LSB40026981`).

Zitate (wörtlich, Auszüge in „…“):
* **§ 1 Abs 2:** „aller im gemeinsamen Haushalt lebenden Personen“; die Tabelle nennt je Bezirk und Zeile „Personen im Haushalt“ den
  höchstzulässigen Wohnungsaufwand in Euro, die Zeile „ab 12“ für zwölf und mehr Personen.
* **§ 1 Abs 3:** Die Zeile „bei Haushalten mit einer Person um 50 %“ und „bei Haushalten ab zwei Personen um 40 %“, wenn die Wohnung nicht
  aus „einem Zimmer, einer Küche (Kochnische), einem Baderaum (einer Badenische) und einer Toilette“ besteht.
* **§ 1 Abs 4:** entspricht „der Höhe des Wohngrundbetrags gemäß § 11 Abs 1 SUG“ (abweichend von Abs 2 und 3).
* **§ 2:** „Die Wohnbeihilfe wird vom höchstzulässigen Wohnungsaufwand, im Fall niedrigerer tatsächlicher Wohnkosten jedoch von diesen in
  Abzug gebracht; die Differenz sind die anrechenbaren Wohnkosten.“
* **§ 3 Abs 1:** „gleichmäßig auf alle im gemeinsamen Haushalt lebenden Personen aufzuteilen (Kopfquote)“.
* **§ 3 Abs 3:** „vermindern sich die anrechenbaren Wohnkosten auf den Betrag, der dem Anteil aller unterstützen Personen gemäß den Abs 1 und 2 entspricht.“
* **§ 5:** „darf für den daraus resultierenden Mehraufwand keine höhere Leistung gewährt werden“.

Quelle: RIS, CC BY 4.0. Keine Rechtsprechung: Suche nach dem Titel bei Vwgh, Lvwg und Vfgh ohne Treffer mit Rechtssatz zu dieser Verordnung.

## Geltungsbeginn

Die Tabelle des § 1 Abs 2 gilt für Bedarfsmonate ab Jänner 2023 (§ 7 Abs 2, LGBl Nr 4/2023). Vor diesem Tag gibt die Funktion
`hoechstWohnungsaufwand` `none`, weil die frühere Tabelle (LGBl Nr 46/2022, ab Juli 2022) nicht modelliert ist. Die Verordnung selbst
gilt seit 1. Jänner 2021 (§ 6). Beispiel für den Tag davor: `beispiel_vor_2023`.

## Rechtsprechung

Keine. Suche nach *Sozialunterstützungsverordnung-Wohnen* bei Vwgh, Lvwg und Vfgh ohne Rechtssatz zu dieser Verordnung. Die Rechtsprechung
zu § 1 Abs 2 und 3 ist nicht abgefragt. Aussagen des Modells über die Auslegung der Tabelle stammen nur aus dem Wortlaut.

## Spannungen

Keine.

## Befunde

* Der höchstzulässige Wohnungsaufwand ist in jedem der sechs Bezirke mit jeder Person im Haushalt höher (streng monoton bis zur Zeile
  „ab 12“). Im Bezirk Salzburg-Umgebung liegt der Satz in keiner Zeile über dem der Stadt Salzburg (Satz unten). Das folgt aus den
  Tabellenwerten, nicht aus dem Gesetzeszweck.
* Die Abzüge des § 1 Abs 3 gehen für alle Tabellenwerte ohne Rest auf (alle Werte sind Vielfache von 50 Cent), darum rundet das Modell nicht.
* Die Zeile „ab 12“ ist in der Lesart gesetzt, dass sie für jede Zahl von zwölf Personen und mehr gilt (Lesart, siehe Annahmen).

## Annahmen

* `hoechstWohnungsaufwand` setzt voraus, dass kein Fall des § 4 Abs 2 vorliegt; in diesem Fall kann mehr anzuerkennen sein.
* Eingaben sind Tatsachen: Anzahl der Personen im gemeinsamen Haushalt (mindestens eine), Bedarfsmonat (Jahr und Monat),
  vollständige Ausstattung der Wohnung, Unterkunft durch unterhaltspflichtige Personen, der Wohngrundbetrag nach § 11 Abs 1 SUG
  (Eingabe in Cent, der Betrag steht nicht in dieser Verordnung), die tatsächlichen Wohnkosten und die Wohnbeihilfe (Cent).
* Beträge in Cent (Nat). Die Funktionen erzeugen nur Ergebnisse ohne Rest; wo der Text eine Rundung nicht regelt oder die Teilung
  nicht ohne Rest aufgeht, steht `none`. Bedarfsgemeinschaften (§ 3 Abs 2) sind nicht modelliert; die Teilungsfunktionen gelten
  nur ohne sie.
* `none` bedeutet: die Verordnung in dieser Fassung gibt keinen Betrag, weil der Bedarfsmonat vor Jänner 2023 liegt, keine Person im
  Haushalt lebt oder die Anrechnung über die Beihilfe hinausgeht (§ 2 gibt dafür nichts vor).

## Nicht modelliert

* `@nicht-modelliert p1/abs1: Erweiterter Wohngrundbetrag (bis 70 % der Bemessungsgrundlage nach § 10 Abs 1 SUG); die Bemessungsgrundlage steht nicht in dieser Verordnung.`
* `@nicht-modelliert p3/abs2: Bedarfsgemeinschaften, Aufteilung nach dem fiktiven (erweiterten) Wohngrundbetrag je Person; der Wohngrundbetrag steht im SUG.`
* `@nicht-modelliert p4/abs1: Härtefall, „kann“ mit ausdrücklich ohne Rechtsanspruch (Ermessen des Trägers).`
* `@nicht-modelliert p4/abs2: Ausschluss der Änderung nach Tod oder Heimunterbringung; der Begriff „nicht zumutbar“ ist eine Wertung.`
* `@nicht-modelliert p6: Außerkrafttreten der MSV-W und Anträge nach § 47 Abs 2 SUG; keine Berechnung.`
* `@nicht-modelliert p7/abs1: Fassung LGBl Nr 46/2022 (Bedarfsmonate Juli bis Dezember 2022) und die frühere Tabelle; er ist hier nicht gelesen.`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 bis 5 SUV-Wohnen (Salzburg) | `beispiel_stadt_eine_person`, `umland_nie_hoeher_als_stadt`

open AustrianLawLean.Grundlagen (Datum)

namespace AustrianLawLean.SbgSUVW.Wohnen

/-- Politische Bezirke der Spalten der Tabelle in § 1 Abs 2 (in dieser Reihenfolge). -/
inductive Bezirk where
  | stadtSalzburg
  | salzburgUmgebung
  | hallein
  | stJohannImPongau
  | zellAmSee
  | tamsweg
  deriving DecidableEq, Repr

/-- Höchstsätze der Tabelle in § 1 Abs 2 je Bezirk, Zeilen „Personen im Haushalt“ 1 bis 11 und „ab 12“, in Cent.
    @key p1/abs2 -/
def werte : Bezirk → List Nat
  | .stadtSalzburg => [66000, 78000, 96000, 108000, 120000, 132000, 138000, 144000, 150000, 156000, 162000, 168000]
  | .salzburgUmgebung => [64900, 76700, 94400, 106200, 118000, 129800, 135700, 141600, 147500, 153400, 159300, 165200]
  | .hallein => [63800, 75400, 92800, 104400, 116000, 127600, 133400, 139200, 145000, 150800, 156600, 162400]
  | .stJohannImPongau => [62150, 73450, 90400, 101700, 113000, 124300, 129950, 135600, 141250, 146900, 152550, 158200]
  | .zellAmSee => [62150, 73450, 90400, 101700, 113000, 124300, 129950, 135600, 141250, 146900, 152550, 158200]
  | .tamsweg => [60500, 71500, 88000, 99000, 110000, 121000, 126500, 132000, 137500, 143000, 148500, 154000]

/-- Tabellenwert für `k` Personen im Haushalt; ab zwölf Personen die Zeile „ab 12“ (Lesart, siehe Befunde).
    @key p1/abs2 -/
def tabelleCent (b : Bezirk) (k : Nat) : Nat :=
  (werte b).getD (min k 12 - 1) 0

/-- Der Bedarfsmonat fällt in den Geltungsbereich der Fassung LGBl Nr 4/2023: ab Jänner 2023 (§ 7 Abs 2).
    @key p7/abs2 -/
def inFassung2023 (bedarfsmonat : Datum) : Bool :=
  Datum.le ⟨2023, 1, 1⟩ bedarfsmonat

/-- Höchstzulässiger Wohnungsaufwand in Cent (§ 1 Abs 2 bis 4).
    Abs 2: die Tabelle je Bezirk und Personenzahl. Abs 3: ohne vollständige Ausstattung (Zimmer, Küche, Baderaum, Toilette)
    um 50 % (eine Person) bzw. 40 % (ab zwei Personen) gemindert. Abs 4: bei Unterkunft durch unterhaltspflichtige Personen
    der Wohngrundbetrag (Eingabe), abweichend von Abs 2 und 3. `none` ohne Person oder vor dem Bedarfsmonat Jänner 2023.
    Gilt nicht für den Fall des § 4 Abs 2 (Tod oder Heimunterbringung des Partners, Wohnungswechsel unzumutbar).
    @key p1/abs2
    @key p1/abs3
    @key p1/abs4 -/
def hoechstWohnungsaufwand (b : Bezirk) (personen : Nat) (stichtag : Datum)
    (ausstattungVollstaendig unterhaltsUnterkunft : Bool) (wohngrundbetrag : Nat) : Option Nat :=
  if 1 ≤ personen && inFassung2023 stichtag then
    if unterhaltsUnterkunft then some wohngrundbetrag
    else
      let t := tabelleCent b personen
      if ausstattungVollstaendig then some t
      else if personen = 1 then some (t - t / 2)
      else some (t - t * 4 / 10)
  else none

/-- Anrechenbare Wohnkosten in Cent (§ 2 Satz 2): die Wohnbeihilfe wird von der kleineren Größe aus höchstzulässigem
    Wohnungsaufwand und tatsächlichen Wohnkosten abgezogen; die Differenz sind die anrechenbaren Wohnkosten.
    Übersteigt die Beihilfe diese Grundlage, regelt der Text den Fall nicht: `none`.
    @key p2 -/
def anrechenbareWohnkosten (tatsaechlich hoechst beihilfe : Nat) : Option Nat :=
  let grundlage := min tatsaechlich hoechst
  if beihilfe ≤ grundlage then some (grundlage - beihilfe) else none

/-- Gleichmäßige Aufteilung der anrechenbaren Wohnkosten auf alle Personen im Haushalt (§ 3 Abs 1, Kopfquote).
    Ohne Rest, sonst `none` (der Text regelt keine Rundung). Gilt nur ohne Bedarfsgemeinschaft nach § 3 Abs 2 (nicht modelliert).
    @key p3/abs1 -/
def kopfquote (kosten personen : Nat) : Option Nat :=
  if 1 ≤ personen ∧ kosten % personen = 0 then some (kosten / personen) else none

/-- Nur für die Sonderregel des § 3 Abs 3 Satz 2: Ein Kind, das nicht ständig im Haushalt lebt, zählt als unterstützte Person, wenn es in einer Maßnahme der vollen Erziehung
    oder in einer Einrichtung der Hilfe zur Teilhabe ist und in seiner Freizeit regelmäßig im Haushalt der hilfesuchenden Person aufhält (§ 3 Abs 3 Z 1 und 2;
    der Schlussteil gilt für beide Punkte). Lesart: Ist nur einer erfüllt, greift die Sonderregel nicht.
    `false` heißt nicht, dass ein ständig im Haushalt lebendes, unterstütztes Kind nicht zählt (§ 3 Abs 3 Satz 1).
    @key p3/abs3/satz2
    @key p3/abs3/z1
    @key p3/abs3/z2
    @key p3/abs3/s1 -/
def kindInErziehungZaehltFestgestellt (massnahmeOderEinrichtung regelmaessigImHaushalt : Bool) : Bool :=
  massnahmeOderEinrichtung && regelmaessigImHaushalt

/-- Anrechenbare Wohnkosten bei Haushalten mit Personen, die keine Sozialunterstützung erhalten (§ 3 Abs 3 Satz 1):
    die Kosten vermindern sich auf den Anteil der unterstützten Personen an allen Personen im Haushalt, ohne Rest, sonst `none`.
    Gilt nur ohne Bedarfsgemeinschaft (§ 3 Abs 2 nicht modelliert: dort richtet sich der Anteil nach dem fiktiven Wohngrundbetrag).
    @key p3/abs3/satz1 -/
def anteilUnterstuetzt (kosten gesamt unterstuetzt : Nat) : Option Nat :=
  if 1 ≤ gesamt ∧ unterstuetzt ≤ gesamt ∧ (kosten * unterstuetzt) % gesamt = 0 then
    some (kosten * unterstuetzt / gesamt)
  else none

/-- Mehraufwand aus einer Mietzinserhöhung durch eine Vertragsänderung ohne Zustimmung der Bezirksverwaltungsbehörde
    gibt keine höhere Leistung (§ 5). Die Eingabe „abweichende Änderung“ fasst die Änderung vom bisherigen Vertrag oder von
    einer Wertsicherungsvereinbarung und die Neuvereinbarung nach Auflösung des Mietvertrags zusammen (beide Sätze des § 5).
    @key p5 -/
def mehraufwandAusgeschlossenFestgestellt (ohneZustimmungBVB abweichendeAenderung mietzinsErhoeht : Bool) : Bool :=
  ohneZustimmungBVB && abweichendeAenderung && mietzinsErhoeht

/-! ## Sätze und Beispiele -/

/-- Ausgewiesen: Der Höchstsatz steigt in jedem Bezirk mit jeder Person im Haushalt. -/
theorem werte_streng_steigend (b : Bezirk) :
    (List.zip (werte b) (werte b).tail).all (fun p => decide (p.1 < p.2)) = true := by
  cases b <;> decide

/-- Nicht-trivial: Im Umland liegt der Höchstsatz für keine Haushaltsgröße über dem der Stadt Salzburg. -/
theorem umland_nie_hoeher_als_stadt :
    (List.zip (werte .salzburgUmgebung) (werte .stadtSalzburg)).all (fun p => decide (p.1 ≤ p.2)) = true := by
  decide

/-- Alle Tabellenwerte sind Vielfache von 50 Cent; die Abzüge von 50 % und 40 % gehen daher ohne Rest auf. -/
theorem werte_vielfache_von_50 (b : Bezirk) : ∀ x ∈ werte b, x % 50 = 0 := by
  cases b <;> decide

/-- Die beiden Abzüge des § 1 Abs 3 lassen ganze Cent übrig, wenn der Wert ein Vielfaches von 50 ist. -/
theorem abzug_ohne_rest (x : Nat) (h : x % 50 = 0) : x / 2 * 2 = x ∧ x * 4 / 10 * 10 = x * 4 := by
  constructor <;> omega

/-- Nicht-Leerheit: Eine Person in der Stadt Salzburg mit vollständiger Wohnung darf 660 Euro (66.000 Cent) beanspruchen. -/
theorem beispiel_stadt_eine_person :
    hoechstWohnungsaufwand .stadtSalzburg 1 ⟨2025, 1, 1⟩ true false 0 = some 66000 := by
  decide

/-- Nicht-Leerheit: Eine Person ohne vollständige Ausstattung in der Stadt Salzburg: die Hälfte, 330 Euro. -/
theorem beispiel_stadt_unvollstaendig :
    hoechstWohnungsaufwand .stadtSalzburg 1 ⟨2025, 1, 1⟩ false false 0 = some 33000 := by
  decide

/-- Nicht-Leerheit: Zwei Personen in Tamsweg ohne vollständige Ausstattung: 40 % Abzug von 715 Euro, also 429 Euro. -/
theorem beispiel_tamsweg_zwei_unvollstaendig :
    hoechstWohnungsaufwand .tamsweg 2 ⟨2025, 6, 1⟩ false false 0 = some 42900 := by
  decide

/-- Nicht-Leerheit: Unterkunft durch unterhaltspflichtige Personen: der Wohngrundbetrag (Eingabe) gilt. -/
theorem beispiel_unterhaltspflicht :
    hoechstWohnungsaufwand .tamsweg 3 ⟨2024, 1, 1⟩ true true 50000 = some 50000 := by
  decide

/-- Ausgewiesen: ab zwölf Personen gilt die Zeile „ab 12“ (Lesart). -/
theorem beispiel_ab_zwoelf :
    hoechstWohnungsaufwand .stadtSalzburg 15 ⟨2025, 1, 1⟩ true false 0 = some 168000 := by
  decide

/-- Keine Tabelle vor dem Bedarfsmonat Jänner 2023 (§ 7 Abs 2): `none`, nicht der heutige Betrag. -/
theorem beispiel_vor_2023 :
    hoechstWohnungsaufwand .stadtSalzburg 1 ⟨2022, 12, 1⟩ true false 0 = none := by
  decide

/-- Ausgewiesen: Die anrechenbaren Wohnkosten sind höchstens die tatsächlichen Wohnkosten. -/
theorem anrechenbar_hoechstens_tatsaechlich (t h b x : Nat) (hx : anrechenbareWohnkosten t h b = some x) : x ≤ t := by
  unfold anrechenbareWohnkosten at hx
  dsimp only at hx
  by_cases hc : b ≤ min t h
  · simp only [hc, ↓reduceIte, Option.some.injEq] at hx
    omega
  · simp only [hc, ↓reduceIte] at hx
    cases hx

/-- Beispiel: Wohnkosten 800 Euro, Höchstsatz 660 Euro, keine Beihilfe: 660 Euro sind anrechenbar. -/
theorem beispiel_anrechenbar :
    anrechenbareWohnkosten 80000 66000 0 = some 66000 := by
  decide

/-- Beispiel: Wohnkosten 500 Euro, Höchstsatz 660 Euro, Beihilfe 100 Euro: 400 Euro sind anrechenbar. -/
theorem beispiel_anrechenbar_beihilfe :
    anrechenbareWohnkosten 50000 66000 10000 = some 40000 := by
  decide

/-- Beispiel: Beihilfe größer als die Grundlage: der Text regelt das nicht. -/
theorem beispiel_beihilfe_zu_hoch :
    anrechenbareWohnkosten 50000 66000 60000 = none := by
  decide

/-- Die Kopfquote geht ohne Rest auf: Quote mal Personen ergibt die Kosten. -/
theorem kopfquote_geht_auf (k n q : Nat) (h : kopfquote k n = some q) : q * n = k := by
  unfold kopfquote at h
  split at h
  · simp only [Option.some.injEq] at h
    subst h
    rename_i hc
    exact Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero hc.2)
  · simp at h

/-- Beispiel: 1.200 Euro auf drei Personen: 400 Euro je Person. -/
theorem beispiel_kopfquote : kopfquote 120000 3 = some 40000 := by
  decide

/-- Beispiel: Drei Personen, von denen zwei unterstützt werden, 1.200 Euro: 800 Euro. -/
theorem beispiel_anteil_unterstuetzt : anteilUnterstuetzt 120000 3 2 = some 80000 := by
  decide

/-- Beispiel: Ein Kind mit nur einer der beiden Voraussetzungen zählt nicht (der Schlussteil gilt für beide Punkte). -/
theorem beispiel_kind_nur_eine_bedingung :
    kindInErziehungZaehltFestgestellt true false = false ∧ kindInErziehungZaehltFestgestellt true true = true := by
  decide

/-- Beispiel: Vertragsänderung ohne Zustimmung, abweichend und mit Mietzinserhöhung: Der Ausschluss greift.
    Mit Zustimmung gilt die Ausschlussregel nicht. -/
theorem beispiel_mehraufwand :
    mehraufwandAusgeschlossenFestgestellt true true true = true ∧
      mehraufwandAusgeschlossenFestgestellt false true true = false := by
  decide

end AustrianLawLean.SbgSUVW.Wohnen
