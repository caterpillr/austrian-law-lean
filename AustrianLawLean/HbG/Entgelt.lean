import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.UrlG.Anspruch

/-!
# Hausbesorgergesetz: Sonderzahlungen, Entgeltfortzahlung und Urlaub (§§ 7 Abs 2, 14, 15 HbG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Hausbesorgergesetz – HbG, BGBl. Nr. 16/1970, zuletzt geändert
durch BGBl. I Nr. 138/2013 (Gesetzesnummer `10008251`): § 7 (`NOR40124800`, in Kraft seit 1. 7. 2011), § 14 (`NOR40157318`, in Kraft
seit 1. 6. 2014), § 14a (`NOR40124806`), § 15 (`NOR12096153`, in Kraft seit 1. 1. 1984).

Zitate:
* **§ 7 Abs 2 HbG:** „Ferner gebührt dem Hausbesorger ein Urlaubszuschuß in der Höhe des für den Monat Mai gebührenden Entgelts und
  eine Weihnachtsremuneration in der Höhe des für den Monat November gebührenden Entgelts. Der Urlaubszuschuß ist bei Antritt des
  Urlaubes, spätestens jedoch bis zum 30. Juni, die Weihnachtsremuneration spätestens bis zum 30. November eines jeden Jahres
  auszuzahlen. Beginnt oder endet das Dienstverhältnis während des Kalenderjahres, so gebühren dem Hausbesorger Urlaubszuschuß und
  Weihnachtsremuneration, entsprechend der in diesem Kalenderjahr zurückgelegten Dienstzeit, anteilsmäßig.“
* **§ 14 Abs 1 HbG** (Staffel für Arbeitsjahre ab 2001, § 31 Abs 1c; davor `HbG.Dienstverhinderung`): „Ist der Hausbesorger nach Antritt des Dienstes durch Krankheit (Unglücksfall) an der Leistung seiner Dienste
  verhindert, ohne dass er die Verhinderung vorsätzlich oder durch grobe Fahrlässigkeit herbeigeführt hat, so behält er seinen
  Anspruch auf das gesamte Entgelt (§§ 7, 12 und 13) bis zur Dauer von sechs Wochen. Der Anspruch auf Entgelt erhöht sich auf die
  Dauer von acht Wochen, wenn das Arbeitsverhältnis fünf Jahre, von zehn Wochen, wenn es fünfzehn Jahre und von zwölf Wochen, wenn es
  fünfundzwanzig Jahre ununterbrochen gedauert hat. Durch jeweils vier weitere Wochen behält der Hausbesorger den Anspruch auf das
  halbe Entgelt.“
* **§ 14 Abs 3 HbG:** „Ist der Entgeltanspruch nach Abs. 1 und 2 innerhalb eines Dienstjahres ausgeschöpft, so gebührt bei einer
  weiteren Dienstverhinderung infolge Krankheit (Unglücksfall) innerhalb desselben Dienstjahres das gesamte Entgelt (§§ 7, 12 und 13)
  in der Höhe von 49 v.H. jeweils bis zur Dauer von 14 Tagen. Die Dauer dieses Entgeltanspruches erhöht sich auf 21 Tage, wenn das
  Dienstverhältnis zwei Jahre und auf 28 Tage, wenn das Dienstverhältnis fünf Jahre gedauert hat.“
* **§ 14 Abs 4 HbG:** „Im Falle der Arbeitsverhinderung durch einen Arbeitsunfall oder eine Berufskrankheit im Sinne der Vorschriften
  über die gesetzliche Unfallversicherung gebührt das gesamte Entgelt (§§ 7, 12 und 13) ohne Rücksicht auf andere Zeiten einer
  Arbeitsverhinderung bis zur Dauer von acht Wochen. Der Anspruch auf das Entgelt erhöht sich auf die Dauer von zehn Wochen, wenn
  das Arbeitsverhältnis 15 Jahre ununterbrochen gedauert hat.“
* **§ 14a HbG:** „Die Bestimmungen des § 2 Abs. 3, 5 zweiter Satz und 7, der §§ 3, 4, 5, 6 und 7 sowie des Abschnittes 2 des
  Entgeltfortzahlungsgesetzes (EFZG), BGBl. Nr. 399/1974, sind anzuwenden.“
* **§ 15 Abs 1 HbG:** „Dem Hausbesorger gebührt in jedem Dienstjahr ein ununterbrochener Urlaub, auf den die Vorschriften des
  Artikels I Abschnitt 1 des Bundesgesetzes vom 7. Juli 1976 betreffend die Vereinheitlichung des Urlaubsrechtes und die Einführung
  einer Pflegefreistellung, BGBl. Nr. 390, mit der Maßgabe anzuwenden sind, daß an Stelle des Urlaubsausmaßes von 30 Werktagen ein
  Urlaubsausmaß von 35 Kalendertagen und an Stelle des Urlaubsausmaßes von 36 Werktagen ein Urlaubsausmaß von 42 Kalendertagen tritt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026 im RIS: Justiz mit den Normen „HbG §7“ (16 Treffer, zehn gezeigt: Entgeltfragen im Zusammenhang mit den
Betriebskosten nach dem MRG, etwa RS0126241, RS0108599), „HbG §14“ und „HbG §15“ (je keine Treffer). Keine der gelesenen
Entscheidungen betrifft die Staffeln dieses Moduls; die Rechtssätze zu § 7 beziehen sich auf die Höhe des Entgelts und auf die
Überwälzung auf Mieter, die hier nicht modelliert sind. Daher gibt es in diesem Modul keinen Rechtsprechungssatz.

## Befunde

* **Die Staffel der Krankheit ist nie länger als die des EFZG** (`volle_wochen_nie_laenger_als_efzg`): Der Hausbesorger behält bei
  Krankheit das volle Entgelt nach Zahlen höchstens so lange wie ein Arbeitnehmer nach der Staffel des § 2 Abs 1 EFZG, wie sie
  `EFZG.Krankenstand.volleWochenKrankheit` modelliert; bei 1 bis 4 vollendeten Dienstjahren sechs statt acht Wochen (`krankheit_vier_jahre_sechs_statt_acht`). Das ist ein Vergleich der
  beiden Zahlenreihen. Ob und wie § 14a (der nur Teile des EFZG nennt) darauf wirkt, ist nicht modelliert.
* **Bei Arbeitsunfall nach 25 Jahren weniger als bei Krankheit** (`unfall_laenger_gdw`, `krankheit_laenger_ab_25`): Die Wochen mit
  vollem Entgelt sind bei Arbeitsunfall oder Berufskrankheit genau dann länger als bei Krankheit, wenn das Dienstverhältnis noch keine
  fünf Jahre gedauert hat (8 gegen 6); ab 25 Jahren sind es bei Krankheit zwölf, bei Unfall nur zehn (die vier Wochen mit halbem Entgelt
  stehen nach dem Wortlaut nur in Abs 1, siehe Annahme 2).
* **Urlaub in Kalendertagen ist dasselbe in Wochen** (`urlaub_wochen_gleich`): 35 Kalendertage sind fünf, 42 sind sechs Wochen,
  genau wie 30 und 36 Werktage nach § 2 Abs 1 UrlG; die Umstellung auf Kalendertage ändert das Ausmaß nicht, nur die Zählweise.
* **Teilzeitraum** (`anteilig_le`, `anteilig_voll`, `anteilig_mono`): Der anteilige Urlaubszuschuss ist nie höher als der volle,
  gleich dem vollen bei ganzjähriger Dienstzeit und wächst mit der Dienstzeit.

**Annahmen:** (1) „Dienstjahre“ sind vollendete Jahre ununterbrochener Dauer (Lesart von „fünf Jahre … ununterbrochen gedauert
hat“); die Unterbrechungsregeln des § 14 stehen nicht im Gesetzestext. (2) Die vier Wochen mit halbem Entgelt gelten nach dem
Wortlaut („Durch jeweils vier weitere Wochen“) nur im Anschluss an die Wochen des Abs 1, für Abs 4 (Arbeitsunfall) nennt das Gesetz
sie nicht; das Modell setzt dort keine (wie `EFZG.Krankenstand.halbeWochen`). (3) „Anteilsmäßig“ in § 7 Abs 2 ist als Verhältnis der
Dienstzeittage zu den Tagen des Kalenderjahres gelesen und **abgerundet** auf ganze Cent (**Lesart**; das Gesetz nennt weder
Maßeinheit noch Rundung; ein Verhältnis in Monaten wäre ebenso lesbar). (4) Das Urlaubsausmaß nach Dienstjahren wird aus
`UrlG.Anspruch.ausmass` übernommen (Vordienstzeiten sind dort bereits eingerechnet, wenn der Aufrufer sie in die Monate einbezieht).

## Nicht modelliert

* Die Beträge des Entgelts selbst (§ 7 Abs 1 und 4, Mindestlohntarif des Bundeseinigungsamtes, Ortsgebrauch); die Rechnung aus den
  Entgeltanteilen, Materialkostenersatz und Maßstab (§ 7 Abs 5 und 6, §§ 8 und 12): `HbG.Verguetung`.
* Die Anrechnung der Tage nach § 14 Abs 3 neben Abs 1 und 2 und das Zusammentreffen mehrerer Krankenstände in einem Dienstjahr;
  die Verweisung des § 14a auf das EFZG.
* Der Urlaubsverbrauch, das Verhältnis zum Urlaubsentgelt nach § 6 UrlG.
* Verschulden, Aufenthalte, Vertretung, Mutterschutz und Karenz (§§ 14 Abs 2 und 5, 14b, 17) und die Fassung des § 14 bis 2000:
  `HbG.Dienstverhinderung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 Abs 2, 14, 15 HbG | `unfall_laenger_gdw`, `volle_wochen_nie_laenger_als_efzg`, `urlaub_wochen_gleich`, `anteilig_le`

namespace AustrianLawLean.HbG.Entgelt

open AustrianLawLean.Grundlagen
open AustrianLawLean.EFZG.Krankenstand (Ursache)

/-! ## Urlaubszuschuss und Weihnachtsremuneration (§ 7 Abs 2) -/

/-- § 7 Abs 2 Satz 3: Anteil an einer Sonderzahlung bei Beginn oder Ende des Dienstverhältnisses im Kalenderjahr: Betrag in Cent
    mal Dienstzeittage durch Tage des Kalenderjahres, abgerundet (**Lesart**, Annahme 3 im Dateikopf). -/
def anteilig (betrag tage jahrestage : Nat) : Nat := betrag * tage / jahrestage

/-- § 7 Abs 2 Satz 1: Der Urlaubszuschuss hat die Höhe des Entgelts für Mai, anteilig nach Satz 3. -/
def urlaubszuschuss (maiEntgelt tage jahrestage : Nat) : Nat := anteilig maiEntgelt tage jahrestage

/-- § 7 Abs 2 Satz 1: Die Weihnachtsremuneration hat die Höhe des Entgelts für November, anteilig nach Satz 3. -/
def weihnachtsremuneration (novemberEntgelt tage jahrestage : Nat) : Nat := anteilig novemberEntgelt tage jahrestage

/-- § 7 Abs 2 Satz 2: Der Urlaubszuschuss ist bei Antritt des Urlaubes auszuzahlen, spätestens bis zum 30. Juni des Jahres `jahr`
    (`antritt`: Tag des Urlaubsantritts, falls bis dahin Urlaub angetreten wird; sonst `none`). -/
def faelligUrlaubszuschuss (jahr : Nat) (antritt : Option Datum) : Datum :=
  match antritt with
  | some d => if Datum.le d ⟨jahr, 6, 30⟩ then d else ⟨jahr, 6, 30⟩
  | none => ⟨jahr, 6, 30⟩

/-- § 7 Abs 2 Satz 2: Die Weihnachtsremuneration ist spätestens bis zum 30. November des Jahres `jahr` auszuzahlen. -/
def faelligWeihnachtsremuneration (jahr : Nat) : Datum := ⟨jahr, 11, 30⟩

/-- **Satz (Anteil nie höher als das Ganze):** Bei höchstens `jahrestage` Dienstzeittagen ist der anteilige Betrag nie höher als
    der volle. -/
theorem anteilig_le (b t j : Nat) (h : t ≤ j) : anteilig b t j ≤ b := by
  unfold anteilig
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm j b]; exact Nat.mul_le_mul_left b h)

/-- **Satz (ganzes Jahr):** Bei Dienstzeit über das ganze Kalenderjahr gebührt der volle Betrag. -/
theorem anteilig_voll (b j : Nat) (hj : 0 < j) : anteilig b j j = b := by
  unfold anteilig
  exact Nat.mul_div_cancel b hj

/-- **Satz (Monotonie):** Mehr Dienstzeittage geben nie weniger. -/
theorem anteilig_mono (b t t' j : Nat) (h : t ≤ t') : anteilig b t j ≤ anteilig b t' j := by
  unfold anteilig
  exact Nat.div_le_div_right (Nat.mul_le_mul_left b h)

/-- **Satz (Fälligkeit):** Der Urlaubszuschuss ist nie später als am 30. Juni fällig (für jeden Urlaubsantritt, auch einen späteren). -/
theorem faellig_spaetestens_30_juni (jahr : Nat) (a : Option Datum) :
    Datum.le (faelligUrlaubszuschuss jahr a) ⟨jahr, 6, 30⟩ = true := by
  unfold faelligUrlaubszuschuss
  cases a with
  | none => simp [Datum.le]
  | some d =>
    show Datum.le (if Datum.le d ⟨jahr, 6, 30⟩ = true then d else ⟨jahr, 6, 30⟩) ⟨jahr, 6, 30⟩ = true
    split
    · assumption
    · simp [Datum.le]

/-- Beispiel (Rechnung): Hat ein Dienstverhältnis (Altvertrag vor dem 1. Juli 2000, § 31 Abs 5) in einem Kalenderjahr nur 92 Dienstzeittage von 365 (etwa weil es nach 92 Tagen endet); bei einem Entgelt von
    3 000 Euro (300 000 Cent) im Mai gebühren 75 616 Cent (abgerundet), im Vollbeschäftigungsjahr 300 000 Cent. -/
theorem beispiel_anteilig :
    urlaubszuschuss 300000 92 365 = 75616 ∧ urlaubszuschuss 300000 365 365 = 300000 ∧
    weihnachtsremuneration 310000 92 365 = 78136 := by decide

/-- Beispiel (Fälligkeit): Tritt der Hausbesorger den Urlaub am 15. Juni 2026 an, ist der Zuschuss am 15. Juni fällig; am 2. Juli
    oder ohne Urlaub am 30. Juni; die Weihnachtsremuneration am 30. November. -/
theorem beispiel_faelligkeit :
    faelligUrlaubszuschuss 2026 (some ⟨2026, 6, 15⟩) = ⟨2026, 6, 15⟩ ∧
    faelligUrlaubszuschuss 2026 (some ⟨2026, 6, 30⟩) = ⟨2026, 6, 30⟩ ∧
    faelligUrlaubszuschuss 2026 (some ⟨2026, 7, 1⟩) = ⟨2026, 6, 30⟩ ∧
    faelligUrlaubszuschuss 2026 (some ⟨2026, 7, 2⟩) = ⟨2026, 6, 30⟩ ∧
    faelligUrlaubszuschuss 2026 none = ⟨2026, 6, 30⟩ ∧
    faelligWeihnachtsremuneration 2026 = ⟨2026, 11, 30⟩ := by decide

/-! ## Entgeltfortzahlung bei Krankheit und Arbeitsunfall (§ 14 Abs 1, 3, 4) -/

/-- § 14 Abs 1 Satz 1 und 2: Wochen mit vollem Entgelt bei Krankheit (Unglücksfall): 6, bei 5 Dienstjahren 8, bei 15 Jahren 10, bei
    25 Jahren 12. -/
def volleWochenKrankheit (dienstjahre : Nat) : Nat :=
  if 25 ≤ dienstjahre then 12
  else if 15 ≤ dienstjahre then 10
  else if 5 ≤ dienstjahre then 8
  else 6

/-- § 14 Abs 4: Wochen mit vollem Entgelt bei Arbeitsunfall oder Berufskrankheit: 8, bei 15 Dienstjahren 10. -/
def volleWochenUnfall (dienstjahre : Nat) : Nat :=
  if 15 ≤ dienstjahre then 10 else 8

/-- Wochen mit vollem Entgelt je nach Ursache (§ 14 Abs 1 und 4). -/
def volleWochen (u : Ursache) (dienstjahre : Nat) : Nat :=
  match u with
  | .krankheit => volleWochenKrankheit dienstjahre
  | .arbeitsunfallOderBerufskrankheit => volleWochenUnfall dienstjahre

/-- § 14 Abs 1 Satz 3: „Durch jeweils vier weitere Wochen“ das halbe Entgelt; für Arbeitsunfall nennt Abs 4 keine (Annahme 2). -/
def halbeWochen (u : Ursache) : Nat :=
  match u with
  | .krankheit => 4
  | .arbeitsunfallOderBerufskrankheit => 0

/-- Entgelt in Prozent in der `woche`-ten Woche (ab 1) einer Dienstverhinderung (§ 14 Abs 1 und 4), im ersten Krankenstand eines
    Dienstjahres: 100 in den Wochen mit vollem, 50 in den Wochen mit halbem Entgelt, sonst 0. Woche 0 gibt es nicht (0). -/
def prozentInWoche (u : Ursache) (dienstjahre woche : Nat) : Nat :=
  if woche = 0 then 0
  else if woche ≤ volleWochen u dienstjahre then 100
  else if woche ≤ volleWochen u dienstjahre + halbeWochen u then 50
  else 0

/-- § 14 Abs 3 Satz 2: Tage mit Entgelt in Höhe von 49 v.H. bei weiterer Verhinderung infolge Krankheit im selben Dienstjahr, nach
    Ausschöpfung der Ansprüche aus Abs 1 und 2: 14, ab 2 Dienstjahren 21, ab 5 Dienstjahren 28. -/
def weitereTage (dienstjahre : Nat) : Nat :=
  if 5 ≤ dienstjahre then 28 else if 2 ≤ dienstjahre then 21 else 14

/-- § 14 Abs 3 Satz 1: Höhe des Entgelts bei der weiteren Verhinderung: 49 v.H. -/
def weitereProzent : Nat := 49

/-- **Satz (Staffel der Krankheit wächst):** Mit mehr Dienstjahren gibt es nie weniger Wochen mit vollem Entgelt. -/
theorem volle_wochen_krankheit_mono (a b : Nat) (h : a ≤ b) : volleWochenKrankheit a ≤ volleWochenKrankheit b := by
  unfold volleWochenKrankheit
  repeat' split
  all_goals omega

/-- **Satz (Staffel des Unfalls wächst):** Dasselbe für Arbeitsunfall und Berufskrankheit. -/
theorem volle_wochen_unfall_mono (a b : Nat) (h : a ≤ b) : volleWochenUnfall a ≤ volleWochenUnfall b := by
  unfold volleWochenUnfall
  repeat' split
  all_goals omega

/-- **Satz (Prozente fallen):** Innerhalb eines Krankenstandes steigt das Entgelt von Woche zu Woche nie: Es fällt von 100 über 50 auf 0. -/
theorem prozent_antiton (u : Ursache) (dj w w' : Nat) (h : w ≤ w') (hw : 1 ≤ w) :
    prozentInWoche u dj w' ≤ prozentInWoche u dj w := by
  unfold prozentInWoche
  repeat' split
  all_goals omega

/-- Hilfssatz zu `prozent_dienstjahre_mono`: Die Prozentstaffel für `x` volle und vier halbe Wochen ist in `x` monoton. -/
theorem staffel_mono (x y w : Nat) (h : x ≤ y) :
    (if w = 0 then 0 else if w ≤ x then 100 else if w ≤ x + 4 then 50 else 0) ≤
      (if w = 0 then 0 else if w ≤ y then 100 else if w ≤ y + 4 then 50 else 0) := by
  repeat' split
  all_goals omega

/-- **Satz (Dienstjahre helfen):** Mit mehr Dienstjahren gibt es in keiner Woche weniger Entgelt (bei Krankheit). -/
theorem prozent_dienstjahre_mono (dj dj' w : Nat) (h : dj ≤ dj') :
    prozentInWoche .krankheit dj w ≤ prozentInWoche .krankheit dj' w :=
  staffel_mono _ _ w (volle_wochen_krankheit_mono dj dj' h)

/-- **Satz (Unfall länger als Krankheit genau unter fünf Dienstjahren):** Die Wochen mit vollem Entgelt sind bei Arbeitsunfall länger
    als bei Krankheit genau dann, wenn das Dienstverhältnis noch keine fünf Jahre gedauert hat. -/
theorem unfall_laenger_gdw (dj : Nat) : volleWochenKrankheit dj < volleWochenUnfall dj ↔ dj < 5 := by
  unfold volleWochenKrankheit volleWochenUnfall
  repeat' split
  all_goals omega

/-- **Satz (Krankheit länger als Unfall ab 25 Jahren):** Ab 25 Dienstjahren gibt es bei Krankheit zwölf, bei Arbeitsunfall nur zehn
    Wochen mit vollem Entgelt (und bei Krankheit zusätzlich vier mit halbem, Annahme 2). -/
theorem krankheit_laenger_ab_25 (dj : Nat) (h : 25 ≤ dj) : volleWochenUnfall dj < volleWochenKrankheit dj := by
  unfold volleWochenKrankheit volleWochenUnfall
  repeat' split
  all_goals omega

/-- **Satz (Zahlenvergleich mit dem EFZG, Krankheit):** Die Staffel des § 14 Abs 1 HbG ist nie länger als die des § 2 Abs 1 EFZG,
    wie `EFZG.Krankenstand.volleWochenKrankheit` sie modelliert (nur Zahlen; zu § 14a siehe „Nicht modelliert“). -/
theorem volle_wochen_nie_laenger_als_efzg (dj : Nat) :
    volleWochenKrankheit dj ≤ EFZG.Krankenstand.volleWochenKrankheit dj := by
  unfold volleWochenKrankheit EFZG.Krankenstand.volleWochenKrankheit
  repeat' split
  all_goals omega

/-- **Beispiel (Abstand zum EFZG):** Bei 1 bis 4 vollendeten Dienstjahren sechs Wochen nach § 14 Abs 1 HbG, acht nach der Staffel des
    EFZG (wie modelliert); ab 5 Jahren gleich. -/
theorem krankheit_vier_jahre_sechs_statt_acht :
    (volleWochenKrankheit 1 = 6 ∧ EFZG.Krankenstand.volleWochenKrankheit 1 = 8) ∧
    (volleWochenKrankheit 4 = 6 ∧ EFZG.Krankenstand.volleWochenKrankheit 4 = 8) ∧
    (volleWochenKrankheit 5 = 8 ∧ EFZG.Krankenstand.volleWochenKrankheit 5 = 8) := by decide

/-- **Satz (Unfall wie im EFZG):** Für Arbeitsunfall und Berufskrankheit stimmt die Staffel des § 14 Abs 4 HbG mit der des § 2
    Abs 5 EFZG (wie modelliert) überein. (ausgewiesen: folgt aus der Definition, Entfaltung eines Zweigs.) -/
theorem volle_wochen_unfall_wie_efzg (dj : Nat) : volleWochenUnfall dj = EFZG.Krankenstand.volleWochenUnfall dj := rfl

/-- **Beispiele (Grenzen beidseitig, § 14 Abs 1):** Bei 4 Dienstjahren sechs Wochen, bei 5 acht; bei 14 acht, bei 15 zehn; bei 24
    zehn, bei 25 zwölf. Im ersten Krankenstand bei 4 Dienstjahren: Woche 6 voll, Woche 7 halb, Woche 10 halb, Woche 11 nichts. -/
theorem krankheit_grenzen :
    volleWochenKrankheit 4 = 6 ∧ volleWochenKrankheit 5 = 8 ∧ volleWochenKrankheit 14 = 8 ∧ volleWochenKrankheit 15 = 10 ∧
    volleWochenKrankheit 24 = 10 ∧ volleWochenKrankheit 25 = 12 ∧
    prozentInWoche .krankheit 4 6 = 100 ∧ prozentInWoche .krankheit 4 7 = 50 ∧ prozentInWoche .krankheit 4 10 = 50 ∧
    prozentInWoche .krankheit 4 11 = 0 := by decide

/-- **Beispiele (Grenzen beidseitig, § 14 Abs 4):** Bei 14 Dienstjahren acht Wochen, bei 15 zehn; ohne halbes Entgelt danach. -/
theorem unfall_grenzen :
    volleWochenUnfall 14 = 8 ∧ volleWochenUnfall 15 = 10 ∧
    prozentInWoche .arbeitsunfallOderBerufskrankheit 14 8 = 100 ∧ prozentInWoche .arbeitsunfallOderBerufskrankheit 14 9 = 0 := by
  decide

/-- **Beispiele (Grenzen beidseitig, § 14 Abs 3):** 14 Tage bei einem Dienstjahr, 21 ab zwei, 28 ab fünf; 49 v.H. -/
theorem weitere_tage_grenzen :
    weitereTage 1 = 14 ∧ weitereTage 2 = 21 ∧ weitereTage 4 = 21 ∧ weitereTage 5 = 28 ∧ weitereProzent = 49 := by decide

/-- **Satz (weitere Tage wachsen):** Mit mehr Dienstjahren gibt es nie weniger Tage nach Abs 3. -/
theorem weitere_tage_mono (a b : Nat) (h : a ≤ b) : weitereTage a ≤ weitereTage b := by
  unfold weitereTage
  repeat' split
  all_goals omega

/-! ## Urlaub (§ 15 Abs 1) -/

/-- § 15 Abs 1: Urlaubsausmaß in Kalendertagen nach den Dienstmonaten: 35 an Stelle von 30 Werktagen, 42 an Stelle von 36 Werktagen
    (das Ausmaß in Werktagen liefert `UrlG.Anspruch.ausmass`, Annahme 4). -/
def urlaubKalendertage (monate : Nat) : Nat :=
  if UrlG.Anspruch.ausmass monate = 36 then 42 else 35

/-- **Satz (nur zwei Ausmaße):** Das Urlaubsausmaß des Hausbesorgers ist immer 35 oder 42 Kalendertage. -/
theorem urlaub_35_oder_42 (m : Nat) : urlaubKalendertage m = 35 ∨ urlaubKalendertage m = 42 := by
  unfold urlaubKalendertage
  split <;> simp

/-- **Satz (Wochen gleich):** Das Ausmaß in vollen Wochen ist in Kalendertagen (durch 7) und in Werktagen (durch 6) dasselbe. -/
theorem urlaub_wochen_gleich (m : Nat) : urlaubKalendertage m / 7 = UrlG.Anspruch.ausmass m / 6 := by
  unfold urlaubKalendertage
  rcases UrlG.Anspruch.ausmass_nur_30_oder_36 m with h | h <;> simp [h]

/-- **Satz (Monotonie):** Mehr Dienstzeit gibt nie weniger Urlaub. -/
theorem urlaub_mono (a b : Nat) (h : a ≤ b) : urlaubKalendertage a ≤ urlaubKalendertage b := by
  have := UrlG.Anspruch.ausmass_monoton a b h
  unfold urlaubKalendertage
  rcases UrlG.Anspruch.ausmass_nur_30_oder_36 a with h1 | h1 <;>
    rcases UrlG.Anspruch.ausmass_nur_30_oder_36 b with h2 | h2 <;> simp [h1, h2] <;> omega

/-- **Beispiel (Grenze beidseitig):** Nach 299 Dienstmonaten (24 vollendete Jahre) 35 Kalendertage, nach 300 (25 Jahre) 42. -/
theorem urlaub_grenze_25_jahre : urlaubKalendertage 299 = 35 ∧ urlaubKalendertage 300 = 42 := by decide

end AustrianLawLean.HbG.Entgelt
