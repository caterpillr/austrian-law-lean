import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Bestattungsgesetz (Gesetz über das Leichen- und Bestattungswesen): Totenbeschau und Bestattungspflicht

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Bestattungsgesetz (Vorarlberg; Langtitel: Gesetz über das Leichen- und Bestattungswesen, LGBl.Nr. 58/1969),
Gesetzesnummer 20000387, Fassung vom 14. Dezember 2026 (Abruf der Gesamtfassung und der Paragraphenseiten am
14. Dezember 2026), CC BY 4.0. Dokumentnummern der geltenden Fassungen: § 7 `LVB40005454` (gültig ab 20. September 2013),
§ 22 `LVB40033028` (gültig ab 1. Jänner 2018). Die Änderung durch LGBl.Nr. 41/1996 steht im Änderungsverzeichnis; der Wortlaut
oben ist der geltende.

**§ 7 Abs 1 Vbg. BestG:** „Der Totenbeschauer hat die Totenbeschau unverzüglich, jedenfalls spätestens 12 Stunden
nach Kenntnis des Todfalles vorzunehmen.“

**§ 22 Abs 1 Vbg. BestG:** „Jede Leiche muss spätestens 72 Stunden nach Eintritt des Todes oder nach ihrer Auffindung
oder Enterdigung bestattet werden. Davon ausgenommen sind Leichen, deren Verwesung durch besondere Vorkehrungen
(entsprechende Aufbewahrung in einem Kühlraum oder Konservierung) verhindert wird; sie sind spätestens nach zehn Tagen zu
bestatten. Eine spätere Bestattung darf nur mit Genehmigung des Bürgermeisters vorgenommen werden. Die Genehmigung ist zu
erteilen, wenn durch eine solche Bestattung weder die Gesundheit gefährdet noch die Pietät verletzt wird. […] Eine solche
Genehmigung ist nicht erforderlich, wenn die Leiche nicht rechtzeitig bestattet werden kann, weil die Maßnahmen zur
Klärung der Todesursache (§ 9 Abs. 2) nicht abgeschlossen sind oder von der Staatsanwaltschaft Einwände gegen die
Vornahme der Bestattung erhoben werden (§ 10 Abs. 2).“

## Lesarten

* **Bezugspunkt der 72 Stunden (Lesart):** Der Satz nennt drei Ereignisse: Eintritt des Todes, Auffindung, Enterdigung.
  Das Modell nimmt die Stunden ab dem für den Fall maßgeblichen Ereignis als Eingabe; welches es ist, entscheidet der
  Aufrufer.
* **„Spätestens 72 Stunden“ und „spätestens nach zehn Tagen“ (Lesart):** Das Modell zählt verstrichene volle Stunden.
  Eine Bestattung nach 72 Stunden ist noch rechtzeitig, nach 73 nicht. Mit Kühlung oder Konservierung sind zehn Tage
  240 Stunden: nach 240 Stunden rechtzeitig, nach 241 nicht.
* **Genehmigung des Bürgermeisters (Wertung):** Die Genehmigung ist nach dem Gesetz zu erteilen, wenn Gesundheit und
  Pietät gewahrt sind. Ob das der Fall ist, ist eine Wertung; das Modell nimmt sie als Parameter.
* **Klärung der Todesursache (Tatsache):** Ist die Klärung noch nicht abgeschlossen oder erhebt die Staatsanwaltschaft
  Einwände (beides fasst die Eingabe `klaerungOffen` zusammen), ist nach dem letzten Satz von § 22 Abs 1 keine Genehmigung nötig. Ob die Bestattung dann zulässig ist, regelt
  § 10 Abs 2 (Totenbeschauschein erst nach Klärung), der nicht modelliert ist. Das Modell gibt deshalb in diesem Fall
  `offen` und nicht `ja` (`klaerung_offen_offen`).

## Rechtsprechung

Abgefragt am 14. Dezember 2026 (Lvwg und Vwgh, Suchworte ‚Bestattung‘ und ‚Bestattungsgesetz‘): Keine gefundene
Entscheidung legt die 72-Stunden-Frist des § 22 Abs 1 aus. Der VwGH 2001/11/0286 vom 18. März 2003 (ECLI:AT:VWGH:2003:2001110286.X00)
gibt den Wortlaut von § 22 Abs 1 und § 3 Abs 1 (Angehörige) in der Fassung LGBl.Nr. 41/1996 wieder, ohne die Frist
auszulegen; er ist nur als Quelle des Wortlauts
genannt, nicht als Rechtssatz.

## Befunde

* **Mit Kühlung ist die Frist strikt länger (`kuehlung_verlaengert_strikt`):** Bei 200 Stunden ist eine Bestattung mit
  Kühlung rechtzeitig, ohne Kühlung nicht. Die Frist beträgt 72 gegen 240 Stunden; das Gesetz nennt die Kühlung als Ausnahme.
* **Die Grenzen liegen beidseitig fest (`bestattung_grenze_ohne_kuehlung`, `bestattung_grenze_mit_kuehlung`):**
  die 72. Stunde ist rechtzeitig, die 73. nicht, und ebenso 240 und 241 mit Kühlung.
* **Zwei Fristen, zwei Ereignisse (`totenbeschau_grenze`):** Der Satz beweist nur die Grenze der Totenbeschau-Frist
  (12 Stunden nach Kenntnis des Todfalles). Die Bestattungsfrist des § 22 Abs 1 zählt nach dem Wortlaut ab Eintritt,
  Auffindung oder Enterdigung; das Modell nimmt die Stunden als Eingabe und vergleicht die beiden Fristen nicht.
* **Offene Klärung ergibt `offen`, nie `ja` (`klaerung_offen_offen`):** Liegt eine offene Klärung vor und ist die Frist
  überschritten, entscheidet das Modell nicht über die Zulässigkeit: der letzte Satz von § 22 Abs 1 befreit von der
  Genehmigung, § 10 Abs 2 setzt aber die Klärung für den Totenbeschauschein voraus (nicht modelliert).

## Nicht modelliert

* Die Todesbescheinigung (§ 6 Abs 3 und 4), die Form des Totenbeschauscheins und seine Voraussetzungen (§ 10 Abs 2). Die
  Todesfallanzeige (§ 5) steht in `VbgBestG/Leiche.lean`, die Bestattungsanlagen in `VbgBestG/Anlagen.lean`.
* Das Verfahren der Genehmigung selbst (Auflagen, Bedingungen). Die Überführung steht in `VbgBestG/Leiche.lean`.
* Die Pflicht, die Leiche bis zur Totenbeschau am Sterbeort zu belassen (§ 6 Abs 3); die Aufbahrung nach § 16 Abs 3 steht
  in `VbgBestG/Leiche.lean`.
* Die Bestattungspflicht für abgetrennte Körperteile (§ 22 Abs 2) und für Leichen, die Einrichtungen der Forschung,
  Lehre oder Heilbehandlung überlassen wurden („ohne unnötigen Verzug“, § 22 Abs 3); für sie gilt die Frist des Modells
  nicht.
-/

-- Modultabelle: §§ 7 Abs 1, 22 Abs 1 Vbg. BestG: Totenbeschau, Bestattungspflicht 72 Stunden und zehn Tage, Genehmigung | `bestattung_grenze_mit_kuehlung`, `klaerung_offen_offen`

namespace AustrianLawLean.VbgBestG.Fristen

open AustrianLawLean.Grundlagen.Wertung

/-- § 7 Abs 1 Vbg. BestG: Die Totenbeschau ist spätestens 12 Stunden nach Kenntnis des Todfalles vorzunehmen. -/
def totenbeschauFristStunden : Nat := 12

/-- § 7 Abs 1 (Lesart: „spätestens 12 Stunden nach Kenntnis“ heißt bis zur 12. Stunde): Die Totenbeschau ist
rechtzeitig, wenn sie `stunden` Stunden nach Kenntnis des Todfalles stattfindet. -/
def totenbeschauRechtzeitig (stunden : Nat) : Bool :=
  decide (stunden ≤ totenbeschauFristStunden)

/-- § 22 Abs 1 Vbg. BestG: 72 Stunden; mit Kühlung oder Konservierung zehn Tage (240 Stunden). `kuehl` ist die
Tatsache der Aufbewahrung in einem Kühlraum oder der Konservierung. -/
def bestattungsfristStunden (kuehl : Bool) : Nat :=
  if kuehl then 240 else 72

/-- § 22 Abs 1 (Lesart, Stunden ab dem maßgeblichen Ereignis): Die Bestattung nach `stunden` Stunden ist rechtzeitig,
wenn sie die Frist nicht überschreitet. -/
def bestattungRechtzeitig (kuehl : Bool) (stunden : Nat) : Bool :=
  decide (stunden ≤ bestattungsfristStunden kuehl)

/-- § 22 Abs 1 als Ergebnis: Ist die Bestattung rechtzeitig, ist sie `ja`. Ist sie nicht rechtzeitig und die Klärung der
Todesursache noch offen (Tatsache `klaerungOffen`), ist nach dem letzten Satz von § 22 Abs 1 keine Genehmigung nötig, die
Zulässigkeit hängt aber an § 10 Abs 2 (nicht modelliert): `offen`. Sonst entscheidet die Genehmigung des Bürgermeisters
(`genehmigung`, Wertung der Gesundheits- und Pietätsfrage). `klaerungOffen` steht für beide Gründe des letzten Satzes:
Klärung der Todesursache nicht abgeschlossen oder Einwände der Staatsanwaltschaft. -/
def bestattungZulaessigW (kuehl : Bool) (stunden : Nat) (klaerungOffen : Bool) (genehmigung : Wertung) : Wertung :=
  if bestattungRechtzeitig kuehl stunden then .ja
  else if klaerungOffen then .offen
  else genehmigung

/-- Eine Kühlung verlängert die Frist: Was ohne Kühlung rechtzeitig ist, ist mit Kühlung erst recht rechtzeitig. -/
theorem kuehlung_verlaengert (h : Nat) (hr : bestattungRechtzeitig false h = true) :
    bestattungRechtzeitig true h = true := by
  simp [bestattungRechtzeitig, bestattungsfristStunden] at hr ⊢
  omega

/-- Die Grenzen ohne Kühlung: 72. Stunde rechtzeitig, 73. nicht mehr. -/
theorem bestattung_grenze_ohne_kuehlung :
    bestattungRechtzeitig false 72 = true ∧ bestattungRechtzeitig false 73 = false := by
  decide

/-- Die Grenzen mit Kühlung: 240. Stunde rechtzeitig, 241. nicht mehr. -/
theorem bestattung_grenze_mit_kuehlung :
    bestattungRechtzeitig true 240 = true ∧ bestattungRechtzeitig true 241 = false := by
  decide

/-- Die Grenzen der Totenbeschau: 12. Stunde rechtzeitig, 13. nicht mehr. -/
theorem totenbeschau_grenze :
    totenbeschauRechtzeitig 12 = true ∧ totenbeschauRechtzeitig 13 = false := by
  decide

/-- Bei offener Klärung und überschrittener Frist ist das Ergebnis `offen`, egal wie die Genehmigung ausfiele. -/
theorem klaerung_offen_offen (kuehl : Bool) (h : Nat) (g : Wertung) (hr : ¬ bestattungRechtzeitig kuehl h = true) :
    bestattungZulaessigW kuehl h true g = .offen := by
  unfold bestattungZulaessigW
  simp [hr]

/-- Mit Kühlung ist die Frist strikt länger: 200 Stunden sind mit Kühlung rechtzeitig, ohne Kühlung nicht. -/
theorem kuehlung_verlaengert_strikt :
    bestattungRechtzeitig true 200 = true ∧ bestattungRechtzeitig false 200 = false := by
  decide

/-- Beispiele, die jedes Ergebnis erreichen: `ja` innerhalb der Frist, `offen` bei offener Klärung nach der Frist,
`nein` nach der Frist ohne Klärung und mit abgelehnter Genehmigung, `offen` ohne Entscheidung der Genehmigung. -/
example : bestattungZulaessigW false 72 false .offen = .ja := by decide
example : bestattungZulaessigW false 80 true .nein = .offen := by decide
example : bestattungZulaessigW false 80 false .nein = .nein := by decide
example : bestattungZulaessigW false 80 false .offen = .offen := by decide

/-- Die allgemeinen Sätze an Zahlen: 48 Stunden ohne Kühlung rechtzeitig, also auch mit; nach 300 Stunden mit Kühlung
und offener Klärung `offen`, auch bei erteilter Genehmigung. -/
example : bestattungRechtzeitig true 48 = true := kuehlung_verlaengert 48 (by decide)
example : bestattungZulaessigW true 300 true .ja = .offen := klaerung_offen_offen true 300 .ja (by decide)

end AustrianLawLean.VbgBestG.Fristen
