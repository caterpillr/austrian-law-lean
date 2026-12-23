/-!
# Notariatstarifgesetz (NTG): Wertgebühr des § 18 Abs 1, Ermäßigung (§ 4), Aufrundung (§ 11), Zeitgebühr (§ 26)

Fassung: RIS, Gesamte Rechtsvorschrift für Notariatstarifgesetz (Gesetzesnummer 10002267, BGBl. Nr. 576/1973),
Fassung vom 22. Dezember 2026, CC BY 4.0. Dokumentnummern (NOR): § 4 NOR40220772; § 11 NOR40022019;
§ 18 NOR40022020; § 26 NOR40022038.

Zitate (Wortlaut der Norm, Anmerkungen des RIS nicht mitgezitiert):
* **§ 4 Z 1 NTG:** „Die tarifmäßige Wertgebühr ermäßigt sich auf die Hälfte, wenn der Notar 1. zur Errichtung eines
  Notariatsaktes einen ihm von der Partei beigestellten endgültigen schriftlichen Entwurf verwenden kann, der,
  abgesehen von den durch die Notariatsform bedingten Zusätzen, keine Änderung oder Ergänzung erfordert“
* **§ 11 NTG:** „Gebührenbeträge sind auf volle 10 Cent aufzurunden.“
* **§ 18 Abs 1 NTG:** „Für zweiseitige Rechtsgeschäfte, soweit sie nicht unter die §§ 19, 20 oder 22 fallen, beträgt
  die Wertgebühr bei einer Bemessungsgrundlage“ … „für je angefangene weitere 70 Euro“ (Z 3; die übrigen Stufen nach
  demselben Muster) … „jedoch nie mehr, als einer Bemessungsgrundlage von 3 633 640 Euro entspräche.“
* **§ 26 NTG:** „für jede, wenn auch bloß angefangene halbe Stunde“ (der Betrag steht in der Anmerkung 1).

Beträge: Die Grundbeträge im Wortlaut von § 18 und § 26 gelten nicht mehr. Die Anmerkungen des RIS
(Anm. 1 bis 9 zu § 18, Anm. 1 zu § 26) geben die Beträge „ab 1.5.2023“ nach BGBl. II Nr. 132/2023 an; das Modell
rechnet mit diesen Beträgen (in Cent). Ob nach dem 22. Dezember 2026 eine weitere Verordnung ergangen ist, ist nicht
abgefragt. Die Anmerkungen nennen daneben die Beträge ab 1. August 2010 (BGBl. II Nr. 218/2010); welche Fassung für
eine konkrete Leistung gilt, ist nicht modelliert.

## Rechtsprechung

Abgefragt: Oberster Gerichtshof, Rechtssätze mit der Norm „NTG“ (27 Treffer, alle gelesen, Normen-Liste). Keiner
verweist auf § 4, § 11, § 18 oder § 26; die Treffer betreffen §§ 1, 2, 3, 5, 7, 8, 9, 12 und 13 NTG. Abgefragt
außerdem: Entscheidungstexte mit dem Wort „Notariatstarif“ (ein Treffer, OGH 1 Ob 67/62, ECLI:AT:OGH0002:1962:0010OB00067.62.0314.000;
er nennt die Norm nur als Grundlage eines Gebührenstreits und enthält keinen Rechtssatz zu den hier modellierten Stellen).
Entscheidungstexte mit dem Suchwort ‚Notariatstarifgesetz‘ beim Verwaltungsgerichtshof (2 Treffer, nach den
Normlisten Gerichts- und Grunderwerbsteuerrecht) und beim Verfassungsgerichtshof (1 Treffer, Umsatzsteuer),
abgefragt am 23. Dezember 2026, nur nach Normliste eingeordnet. Ein Rechtssatz zu § 18 und den Anmerkungen ist
damit nicht bekannt; die Befunde unten stützen sich allein auf den Wortlaut.

## Befunde

* **Der Grundbetrag im Wortlaut ist nicht der geltende Betrag.** Die Wertgebühr für eine Bemessungsgrundlage bis
  70 Euro ist im Text „7,60 Euro“, die Anmerkung nennt seit 1. Mai 2023 12 Euro. Das Modell nimmt die Anmerkungen
  (`wertgebuehr`); wer nur den Grundtext liest, rechnet falsch.
* **Die Stufen zählen ab der Untergrenze der Stufe.** Von 150,01 bis 1 090 Euro kostet jede angefangene weitere 70 Euro 6,90 Euro
  mehr (`wertgebuehr_grenzen`: 15 000 Cent ergibt 2 370, 15 001 ergibt 3 060). Der Betrag an einer Stufengrenze ist
  der Ausgangswert der nächsten Stufe; direkt darüber springt die Gebühr um einen Schritt (109 000 ergibt 12 030,
  109 001 ergibt 14 060).
* **Die Deckelung wirkt erst am Ende.** Oberhalb von 3 633 640 Euro bleibt die Gebühr gleich, 16 060,60 Euro
  (`wertgebuehr_deckel`: 363 364 000 und 363 364 001 Cent ergeben denselben Betrag). Die Deckelung liegt nicht auf einer
  Stufengrenze: 3 633 640 Euro sind 2 906 910 Euro über 726 730 Euro, also 40 volle Schritte zu je 72 670 Euro und ein
  angefangener weiterer Schritt (41 Schritte insgesamt).
* **Die Ermäßigung mit Aufrundung zeigt den Unterschied von Halbieren und Aufrunden.** Die Wertgebühr von 23,70 Euro
  wird bei § 4 Z 1 zu 11,85 Euro; § 11 rundet auf 11,90 Euro auf (`ermaessigung_rundet_auf`). Die Lesart ‚Aufrundung
  erst auf den ermäßigten Betrag‘ ist unten als Annahme genannt.
* **Die Zeitgebühr zählt angefangene halbe Stunden, nicht Minuten.** 30 Minuten kosten 12,90 Euro, 31 Minuten schon
  25,80 Euro (`zeitgebuehr_grenzen`). Sie ist monoton in der Dauer (`zeitgebuehr_monoton`, bewiesen für jede Dauer).

## Annahmen und Lesarten

* **Lesart: Aufrundung nach § 11 auf den ermäßigten Betrag.** Der Wortlaut sagt „ermäßigt sich auf die Hälfte“ und § 11
  rundet „Gebührenbeträge“. Das Modell rundet den halbierten Betrag, nicht die volle Gebühr vor der Halbierung.
* **Lesart: die Fälle des § 4 sind abschließend.** Der Text nennt die drei Fälle als Bedingungen der Ermäßigung. Ohne
  einen davon bleibt es bei der vollen Gebühr. Das ist der Umkehrschluss zum Wortlaut „ermäßigt sich … wenn“ und
  keine Aussage über andere Fälle, die der Text nicht nennt.
* **Tatsachen als Eingaben.** Die drei Voraussetzungen des § 4 sind Eingaben ohne Voreinstellung (`Ermaessigung`). Ob
  der Entwurf „keine Änderung oder Ergänzung erfordert“ (Z 1) oder das Formblatt „ohne wesentliche Änderung“ verwendet
  wird (Z 3), ist eine Tatfrage, die das Modell nicht prüft.
* **Anwendungsbereich als Eingabe.** Die Funktion `wertgebuehr` setzt ein zweiseitiges Rechtsgeschäft voraus, das nicht unter §§ 19, 20 oder 22 fällt und nicht § 18 Abs 2 (Land- und Forstwirtschaft) unterliegt, ohne Erhöhung nach § 3. Ob das zutrifft, ist eine Tatfrage des Aufrufers und wird nicht geprüft.
* **Beträge in Cent (`Nat`).** 12 Euro sind 1 200 Cent, 3 633 640 Euro sind 363 364 000 Cent.
* **Bemessungsgrundlage 0** fällt unter die erste Stufe („bis einschließlich 70 Euro“), die Gebühr ist 12 Euro. Das
  folgt dem Wortlaut; ob eine Tätigkeit ohne Wert überhaupt eine Wertgebühr auslöst, sagt § 5 und ist nicht modelliert.

## Nicht modelliert

* § 3 (Erhöhung der tarifmäßigen Gebühr um bis zum Doppelten und der Zuschlag um die Hälfte für Zeiten zwischen 18 und
  8 Uhr, an Samstagen, Sonntagen und Feiertagen) und § 4a (Behinderung einer Partei).
* § 5 (Bemessung der Wertgebühr, Abs 1 bis 10 einschließlich Gesellschaftsgründung und Wertpapiere) und § 6 (Zeitgebühr
  und Gang zur Partei); § 7 bis § 9 (mehrere Rechtsgeschäfte, unvollendete Tätigkeiten, unwirksame Urkunden).
* § 18 Abs 2 (Liegenschaften der Land- und Forstwirtschaft) und die Tarife der §§ 19, 20, 20a, 21, 22, 23, 24, 25 (Darlehen,
  Vollmachten, Feilbietung, Protest, Verwahrung, Beglaubigung).
* § 28 (Vervielfachung der Zeitgebühr für bestimmte Tätigkeiten, etwa das Dreifache bei letztwilligen Anordnungen, das Vierfache
  bei Schenkungs- und Erbverträgen, das Sechsfache bei sonstigen Verträgen); die Zeitgebühr nach § 26 gilt dort nur als Grundbetrag.
* § 10 (Ersatz der Barauslagen und der Umsatzsteuer), §§ 12 bis 17 (Zahlungspflicht, Verzeichnis, Gütliche Vermittlung),
  §§ 27, 29 bis 35 (Gebühren für mehrere Notare, Entfernung, Schreib- und Abschriftengebühren, Zuschläge durch Verordnung).
* Die Anmerkungen vor 1. Mai 2023 und das Übergangsrecht der Art. XII und § 36a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Z 1 bis 3, § 11, § 18 Abs 1 Z 1 bis 11 und Deckel, § 26 NTG (Stufen der Wertgebühr, Zeitgebühr) | `wertgebuehr_grenzen`, `wertgebuehr_deckel`, `ermaessigung_rundet_auf`, `zeitgebuehr_monoton`

namespace AustrianLawLean.NotTarif.Tarif

/-! ## Wertgebühr (§ 18 Abs 1 Z 1 bis 11) -/

/-- Stufen der Wertgebühr ab 150,01 Euro nach § 18 Abs 1 Z 3 bis Z 11, in Cent:
(über, bis einschließlich, je angefangene weitere Bemessungsgrundlage, um so viel mehr).
Beträge nach den Anmerkungen zu § 18 ab 1. Mai 2023 (BGBl. II Nr. 132/2023). -/
def stufen : List (Nat × Nat × Nat × Nat) :=
  [ (15000, 109000, 7000, 690),
    (109000, 218000, 18000, 2030),
    (218000, 436000, 36000, 2990),
    (436000, 727000, 73000, 5020),
    (727000, 2180000, 182000, 6300),
    (2180000, 7267000, 363000, 7560),
    (7267000, 36336000, 727000, 15110),
    (36336000, 72673000, 3634000, 15110),
    (72673000, 363364000, 7267000, 15110) ]

/-- Deckelung: „jedoch nie mehr, als einer Bemessungsgrundlage von 3 633 640 Euro entspräche“ (§ 18 Abs 1), in Cent. -/
def deckelung : Nat := 363364000

/-- Ein Stufenanteil: die angefangenen Schritte zwischen Untergrenze und Obergrenze, mal Betrag je Schritt.
Die Obergrenze der Stufe ist die Untergrenze der nächsten; eine volle Stufe zählt ganz, die laufende nur bis b. -/
def zuschlag (b : Nat) (stufe : Nat × Nat × Nat × Nat) : Nat :=
  match stufe with
  | (unten, oben, schritt, betrag) => ((min b oben - unten) + schritt - 1) / schritt * betrag

/-- § 18 Abs 1 Z 1 bis Z 11: Wertgebühr für zweiseitige Rechtsgeschäfte in Cent.
Bis einschließlich 70 Euro 12 Euro (Z 1), über 70 bis einschließlich 150 Euro 23,70 Euro (Z 2), danach die Stufen. -/
def wertgebuehr (b : Nat) : Nat :=
  let b' := min b deckelung
  if b' ≤ 7000 then 1200
  else if b' ≤ 15000 then 2370
  else 2370 + (stufen.map (zuschlag b')).foldr (· + ·) 0

/-- Grenzen beidseitig: 70 Euro und 70,01 Euro, 150 Euro und 150,01 Euro, 1 090 Euro und 1 090,01 Euro. -/
theorem wertgebuehr_grenzen :
    wertgebuehr 7000 = 1200 ∧ wertgebuehr 7001 = 2370 ∧
    wertgebuehr 15000 = 2370 ∧ wertgebuehr 15001 = 3060 ∧
    wertgebuehr 109000 = 12030 ∧ wertgebuehr 109001 = 14060 := by
  decide

/-- Dieselbe Grenzprüfung an den weiteren Stufengrenzen: 2 180 Euro, 72 670 Euro und 726 730 Euro. -/
theorem wertgebuehr_grenzen_hoch :
    wertgebuehr 218000 = 26240 ∧ wertgebuehr 218001 = 29230 ∧
    wertgebuehr 7267000 = 231050 ∧ wertgebuehr 7267001 = 246160 ∧
    wertgebuehr 72673000 = 986550 ∧ wertgebuehr 72673001 = 1001660 := by
  decide

/-- Die Deckelung: ab 3 633 640 Euro bleibt die Gebühr gleich (an zwei Stellen geprüft). -/
theorem wertgebuehr_deckel :
    wertgebuehr 363364000 = 1606060 ∧ wertgebuehr 363364001 = 1606060 := by
  decide

/-- Die Deckelung für jede Bemessungsgrundlage ab 3 633 640 Euro (363 364 000 Cent): die Gebühr bleibt 16 060,60 Euro. -/
theorem wertgebuehr_deckel_allgemein (b : Nat) (h : deckelung ≤ b) : wertgebuehr b = 1606060 := by
  have hm : min b deckelung = deckelung := Nat.min_eq_right h
  simp only [wertgebuehr, hm]
  decide

/-- Beispiel: Bemessungsgrundlage 1 500 Euro (150 000 Cent) ergibt 181,20 Euro. -/
example : wertgebuehr 150000 = 18120 := by decide

/-! ## Ermäßigung (§ 4) und Aufrundung (§ 11) -/

/-- § 11: „Gebührenbeträge sind auf volle 10 Cent aufzurunden.“ -/
def aufrunden10 (c : Nat) : Nat := (c + 9) / 10 * 10

/-- Die drei Fälle des § 4 Z 1 bis Z 3 als Tatsachen. Keine Voreinstellung: jede Angabe trägt der Aufrufer. -/
structure Ermaessigung where
  /-- § 4 Z 1: endgültiger schriftlicher Entwurf der Partei für einen Notariatsakt, der abgesehen von den durch die Notariatsform bedingten Zusätzen keine Änderung oder Ergänzung erfordert. -/
  entwurfBeigestellt : Bool
  /-- § 4 Z 2: Privaturkunde über ein Geschäft nach §§ 18 bis 20 und 22 nach § 54 Notariatsordnung bekräftigt. -/
  privaturkundeBekraeftigt : Bool
  /-- § 4 Z 3: Formblatt einer Gebietskörperschaft oder unter öffentlicher Aufsicht stehenden Kreditinstituts oder Versicherungsunternehmung, das der Notar ohne wesentliche Änderung oder Ergänzung verwenden kann. -/
  formblattVerwendbar : Bool

/-- Ob einer der drei Fälle des § 4 vorliegt (Lesart: die Aufzählung ist abschließend). -/
def Ermaessigung.trifft (e : Ermaessigung) : Bool :=
  e.entwurfBeigestellt || e.privaturkundeBekraeftigt || e.formblattVerwendbar

/-- § 4 mit § 11: Liegt einer der Fälle vor, wird die Wertgebühr halbiert und auf volle 10 Cent aufgerundet (Lesart);
sonst gilt die volle Wertgebühr des § 18 Abs 1. -/
def gebuehrNachErmaessigung (e : Ermaessigung) (b : Nat) : Nat :=
  if e.trifft then aufrunden10 (wertgebuehr b / 2) else wertgebuehr b

/-- Ohne Fall des § 4 bleibt die volle Gebühr. -/
def keinFall : Ermaessigung := ⟨false, false, false⟩

/-- Ein Fall des § 4 (Entwurf der Partei). -/
def mitEntwurf : Ermaessigung := ⟨true, false, false⟩

/-- Die Aufrundung wirkt: 23,70 Euro halbiert sind 11,85 Euro, aufgerundet 11,90 Euro. -/
theorem ermaessigung_rundet_auf : gebuehrNachErmaessigung mitEntwurf 7001 = 1190 := by
  decide

/-- Beispiel: 1 500 Euro mit Entwurf der Partei: 181,20 Euro halbiert sind 90,60 Euro. -/
example : gebuehrNachErmaessigung mitEntwurf 150000 = 9060 := by decide

/-- Beispiel: 1 500 Euro ohne Fall des § 4: die volle Gebühr. -/
example : gebuehrNachErmaessigung keinFall 150000 = 18120 := by decide

/-- Eine Ermäßigung trifft nur, wenn einer der drei Fälle vorliegt; ohne Fall bleibt die volle Gebühr. -/
theorem ohne_fall_volle_gebuehr (b : Nat) : gebuehrNachErmaessigung keinFall b = wertgebuehr b := by
  simp [gebuehrNachErmaessigung, Ermaessigung.trifft, keinFall]

/-! ## Zeitgebühr (§ 26) -/

/-- § 26: „für jede, wenn auch bloß angefangene halbe Stunde“ 12,90 Euro (Anm. 1, ab 1. Mai 2023), in Cent.
Nicht erfasst: die Vervielfachung der Zeitgebühr nach § 28 und der Zuschlag nach § 3 Abs 2. -/
def zeitgebuehr (minuten : Nat) : Nat := (minuten + 29) / 30 * 1290

/-- Grenzen: 30 Minuten sind eine halbe Stunde, 31 Minuten sind schon zwei angefangene halbe Stunden. -/
theorem zeitgebuehr_grenzen :
    zeitgebuehr 0 = 0 ∧ zeitgebuehr 1 = 1290 ∧ zeitgebuehr 30 = 1290 ∧
    zeitgebuehr 31 = 2580 ∧ zeitgebuehr 60 = 2580 ∧ zeitgebuehr 61 = 3870 := by
  decide

/-- Die Zeitgebühr steigt nie, wenn die Dauer wächst (für jede Dauer, nicht nur an Beispielen). -/
theorem zeitgebuehr_monoton (a b : Nat) (h : a ≤ b) : zeitgebuehr a ≤ zeitgebuehr b := by
  unfold zeitgebuehr
  exact Nat.mul_le_mul_right _ (Nat.div_le_div_right (by omega))

end AustrianLawLean.NotTarif.Tarif
