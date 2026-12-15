import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Jagdgesetz 2017: Jagdkarte, Jagdgastkarte und Verweigerung (§§ 61, 62, 64, 65)

Fassung: RIS, Landesrecht Burgenland, geltende Fassung am 15. Dezember 2026. Burgenländisches Jagdgesetz 2017
(Gesetzesnummer 20001124, StF LGBl. Nr. 24/2017; die Suchliste nennt Fassungen vom 1. 2. 2023 und 4. 7. 2024). Dokumentnummern
der Einzelbestimmungen (RIS, Liste vom 15. 12. 2026, mit Beginn der geltenden Fassung): § 61 `LBG40026685` (04.07.2024), § 62
`LBG40023392` (01.01.2022), § 64 `LBG40023481` (12.03.2021), § 65 `LBG40018953` (01.05.2017).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 61 Abs 3:** „Voraussetzung für das Erlangen der Jagdkarte ist 1. das Nichtvorliegen eines Verweigerungsgrundes (§ 64),
  2. die jagdliche Eignung der Bewerberin oder des Bewerbers, 3. eine nach den waffenrechtlichen Vorschriften erforderliche
  Ausnahmebewilligung zum Besitz von Jagdwaffen und Jagdmunition.“
* **§ 61 Abs 4 (Satz 1):** „Bei erstmaliger Bewerbung um eine Jagdkarte hat die Bewerberin oder der Bewerber den Nachweis der
  jagdlichen Eignung durch die erfolgreiche Ablegung einer Prüfung vor einer bei der Bezirksverwaltungsbehörde einzurichtenden
  Prüfungskommission zu erbringen (Jagdprüfung).“
* **§ 61 Abs 5 (Satz 1):** „Der Nachweis der jagdlichen Eignung gilt auch als erbracht, wenn die Bewerberin oder der
  Bewerber im Besitze einer gültigen Jagdkarte für ein anderes Bundesland ist.“ (Satz 2 über Universitätsprüfungen nicht
  modelliert.)
* **§ 61 Abs 7:** „Die Bezirksverwaltungsbehörde hat eine Jagdkarte auszustellen, wenn die Voraussetzungen des Abs. 3 vorliegen
  und die Jagdkartenwerberin oder der Jagdkartenwerber die Entrichtung der Jagdkartenabgabe und den Bestand einer
  Jagdhaftpflichtversicherung nachweist.“
* **§ 62 (Gastkarten, Satz 1 Z 1):** „an Jagdgäste, die eine Jagdkarte eines anderen Bundeslandes besitzen, wenn das Bestehen
  einer Jagdhaftpflichtversicherung nachgewiesen wird,“
* **§ 62 (Gültigkeitsdauer):** „Die Jagdgastkarte hat eine Gültigkeitsdauer von 24 Stunden ab dem Zeitpunkt der Ausstellung
  durch die Jagdausübungsberechtigte oder den Jagdausübungsberechtigten oder von einem Monat, gerechnet vom Tag der Ausfolgung
  an den Jagdgast, und gilt für das gesamte Land Burgenland.“
* **§ 64 Abs 1 Z 2 bis 4:** „denen der Besitz von Waffen nach den waffenrechtlichen Vorschriften verboten wurde;“ „die das
  16. Lebensjahr noch nicht vollendet haben;“ „die nach Vollendung des 16. und vor Vollendung des 18. Lebensjahres die
  Zustimmung der gesetzlichen Vertretung nicht nachweisen;“
* **§ 64 Abs 1 Z 5 bis 7 (Auszug):** „die durch eine körperliche Behinderung unfähig sind, mit Jagdwaffen sachgemäß umzugehen;“
  „die dem Missbrauch eines berauschenden Mittels oder Suchtmittels ergeben sind;“ „die an einer psychischen Krankheit oder an
  einer geistigen Behinderung leiden;“
* **§ 64 Abs 1 Z 8:** „die wegen eines Verbrechens oder Vergehens gegen Leib und Leben, begangen durch unvorsichtigen Umgang mit
  Waffen, Munition und Sprengstoffen, gegen die Sittlichkeit oder wegen eines Verbrechens oder Vergehens mit
  Bereicherungsvorsatz gegen fremdes Vermögen im Zusammenhang mit der Jagdausübung rechtskräftig verurteilt worden sind, für
  längstens drei Jahre, gerechnet von dem Tag, an dem die Tilgungsfrist beginnt;“
* **§ 64 Abs 1 Z 9:** „die gemäß § 162 Abs. 1 bestraft wurden, auf die Dauer von längstens drei Jahren ab Rechtskraft der letzten
  Bestrafung.“
* **§ 64 Abs 1 Z 10 (Auszug):** Verurteilung wegen Tierquälerei nach § 222 StGB oder Bestrafung nach dem Naturschutz- oder
  Tierschutzrecht, „wenn die Übertretung in verabscheuungswürdiger Weise (zB Abschuss oder Fangen von nach naturschutzrechtlichen
  Bestimmungen geschützten Tieren) begangen wurde“; ferner wiederholte Bestrafung, „die mit der Jagdausübung im Zusammenhang steht,
  auf die Dauer von längstens drei Jahren ab Rechtskraft der letzten Bestrafung“.
* **§ 64 Abs 1 Z 11:** „denen die Jagdkarte entzogen wurde, für die Dauer der Entziehung.“
* **§ 64 Abs 2:** „Die Verweigerung ist auf mindestens ein Jahr auszusprechen.“
* **§ 65 (Entziehung):** „Wenn Umstände, derentwegen die Ausstellung einer Jagdkarte zu verweigern ist, erst nach Ausstellung der
  Karte eintreten oder der Behörde bekannt werden, hat die Ausstellungsbehörde die Karte zu entziehen. Für die Dauer des Entzuges
  ist § 64 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: RIS-Suche nach „Jagdkarte Burgenland“, Vwgh (15. 12. 2026); die jüngsten Rechtssätze gelesen.
* **VwGH Ro 2026/03/0016** (Entscheidung 6. 7. 2026, ECLI:AT:VWGH:2026:RO2026030016.J02, Rechtssatz): Die Entziehung nach § 65 in
  Verbindung mit § 64 Abs 1 Z 2 setzt „lediglich voraus, dass über den Inhaber der Jagdkarte ein vollziehbares Waffenverbot […]
  verhängt wurde, ohne dass dieses bereits formell rechtskräftig sein müsste.“ Das geht über den Wortlaut („verboten wurde“)
  hinaus und ist deshalb Rechtsprechungssatz: Maßgeblich ist die Vollziehbarkeit, nicht die Rechtskraft.
* Ein weiterer Treffer (VwGH 2011/03/0080, ECLI:AT:VWGH:2013:2011030080.X01) betrifft das Vorgängergesetz (JagdG Bgld 1988) und ist nicht ausgewertet.

## Befunde

* **Ein vollziehbares Waffenverbot verweigert, auch ohne Rechtskraft (`waffenverbot_vollziehbar_nein`):** Die Grenze liegt bei der
  Vollziehbarkeit (VwGH Ro 2026/03/0016); das Modell nimmt das Waffenverbot als vollziehbar, sobald es der Aufrufer so angibt.
* **Unter 16 nie, 16 bis 18 nur mit Zustimmung (`unter_sechzehn_nein`, `grenzen_altersgruende`, `achtzehn_ohne_zustimmung`):** Die Altersgrenzen
  stehen im Gesetz, die Grenzen 15/16 und 17/18 werden je an einem Beispiel gezeigt.
* **Feststehender Grund schlägt offene Wertung (`verurteilung_schlaegt_offen`):** Eine rechtskräftige Verurteilung nach Z 8, deren
  Verweigerungsfrist von drei Jahren ab Beginn der Tilgungsfrist noch läuft, verweigert, auch wenn die Sucht (Z 6) offen ist
  (`verweigerung_vorbei_ja`: danach nicht mehr).
* **Die Mindestdauer ist ein Jahr, die Höchstdauer drei Jahre (`dauer_grenzen`):** § 64 Abs 2 verlangt mindestens ein Jahr; Z 8, Z 9
  und Z 10 (zweiter Fall) setzen die Höchstdauer von drei Jahren. Die Dauer für Altersgründe (Z 3, Z 4) endet mit dem Alter; das
  Modell rechnet das nicht als Dauer.
* **Gastkarte nur mit Jagdkarte eines anderen Bundeslandes (`gast_ohne_jagdkarte_nein`, `gast_mit_karte_ja`):** Die Gastkarte gilt
  24 Stunden oder einen Monat im ganzen Land (§ 62, nicht als Zahl modelliert).

**Annahmen:** Alle Tatsachen sind Pflichtfelder ohne Voreinstellung. Die Wertungen Z 5 bis 7 und Z 10 (verabscheuungswürdig)
gibt der Aufrufer ein. Die Dreijahresfristen nach Z 8, Z 9 und Z 10 (zweiter Fall) sind Tatsachen („läuft noch“); das Modell rechnet
sie nicht aus. Lesart: „Die Verweigerung ist auf mindestens ein Jahr auszusprechen“ (§ 64 Abs 2) gilt für die Verweigerung insgesamt,
also auch für Z 8 bis 11.

## Nicht modelliert

* § 64 Abs 3 und 4 (Verfahren); § 64 Abs 1 Z 10 nur als Auszug.
* § 61 Abs 1 und 2 (Ausstellung, Kosten), Abs 5 Satz 2 (Hochschulprüfungen als Eignungsnachweis) und Abs 6 (Ausländer).
* § 62 Z 2 und 3 (Gastkarten an Staatsangehörige des EWR und Ausland) und die Verordnung über Vordrucke.
* § 63 (Jagdprüfung im Einzelnen), § 65 Satz 2 bis 4 (Dauer der Entziehung und Rückerstattung der Jagdkartenabgabe).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldJagdG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 64 Abs 1 Z 3: Altersgrenze, unter der die Karte nie ausgestellt wird (vollendetes 16. Lebensjahr). -/
def altersgrenzeNie : Nat := 16

/-- § 64 Abs 1 Z 4: Altersgrenze der Zustimmungsregel (vollendetes 18. Lebensjahr). -/
def altersgrenzeZustimmung : Nat := 18

/-- § 64 Abs 1 Z 8, Z 9 und Z 10 (zweiter Fall): Obergrenze der Verweigerungsdauer in Jahren. -/
def dauerObergrenze : Nat := 3

/-- § 64 Abs 2: Untergrenze der Verweigerungsdauer in Jahren. -/
def dauerUntergrenze : Nat := 1

/-- Die Tatsachen und Wertungen über eine Bewerberin oder einen Bewerber. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Bewerber where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- § 64 Abs 1 Z 4: gesetzliche Vertretung hat die Zustimmung nachgewiesen. -/
  zustimmungVertretung : Bool
  /-- § 61 Abs 3 Z 2: jagdliche Eignung nachgewiesen (Jagdprüfung oder anderes Land, § 61 Abs 4 und 5). -/
  jagdlicheEignung : Bool
  /-- § 61 Abs 7: Jagdkartenabgabe entrichtet. -/
  abgabeEntrichtet : Bool
  /-- § 61 Abs 3 Z 3: waffenrechtliche Ausnahmebewilligung erforderlich und vorliegend, oder nicht erforderlich. -/
  waffenAusnahmeOk : Bool
  /-- § 64 Abs 1 Z 2: vollziehbares Waffenverbot (VwGH Ro 2026/03/0016: formelle Rechtskraft nicht nötig). -/
  waffenverbotVollziehbar : Bool
  /-- § 64 Abs 1 Z 5: körperliche Behinderung, die den sachgemäßen Umgang mit Jagdwaffen unmöglich macht (Wertung). -/
  koerperlichUnfaehig : Wertung
  /-- § 64 Abs 1 Z 6: Missbrauch eines berauschenden Mittels oder Suchtmittels (Wertung). -/
  suchtmissbrauch : Wertung
  /-- § 64 Abs 1 Z 7: psychische Krankheit oder geistige Behinderung (Wertung). -/
  psychischKrank : Wertung
  /-- § 64 Abs 1 Z 8: rechtskräftige Verurteilung nach der dort genannten Art. -/
  verurteilungZ8 : Bool
  /-- § 64 Abs 1 Z 8: die Verweigerung für längstens drei Jahre ab Beginn der Tilgungsfrist läuft noch (Tatsache). -/
  verweigerungsfristZ8Laeuft : Bool
  /-- § 64 Abs 1 Z 9: nach § 162 Abs 1 bestraft, Frist drei Jahre ab Rechtskraft der letzten Bestrafung läuft noch. -/
  bestraftZ9FristLaeuft : Bool
  /-- § 64 Abs 1 Z 10, erster Fall: Tierquälerei oder verabscheuungswürdiger Verstoß gegen Natur- oder Tierschutz (Wertung). -/
  tierschutzVerabscheuungswuerdig : Wertung
  /-- § 64 Abs 1 Z 10, zweiter Fall: wiederholt bestraft, mit der Jagdausübung im Zusammenhang. -/
  tierschutzWiederholt : Bool
  /-- § 64 Abs 1 Z 10, zweiter Fall: die Dreijahresfrist ab Rechtskraft der letzten Bestrafung läuft noch. -/
  tierschutzWiederholtFristLaeuft : Bool
  /-- § 64 Abs 1 Z 11: die Jagdkarte wurde entzogen, für die Dauer der Entziehung. -/
  entzogen : Bool
  /-- § 62 Z 1: Jagdkarte eines anderen Bundeslandes (für die Gastkarte). -/
  jagdkarteAnderesLand : Bool
  /-- § 62 Z 1: Haftpflichtversicherung nachgewiesen. -/
  haftpflichtNachgewiesen : Bool
  deriving Repr

/-- § 64 Abs 1 Z 3 und Z 4: Altersgründe. Unter 16 nie; 16 bis 18 ohne Zustimmung. -/
def altersgrund (b : Bewerber) : Bool :=
  b.lebensjahre < altersgrenzeNie
    || (altersgrenzeNie ≤ b.lebensjahre && b.lebensjahre < altersgrenzeZustimmung && !b.zustimmungVertretung)

/-- § 64 Abs 1 Z 2, Z 8, Z 9, Z 11: die feststehenden Gründe. -/
def festerGrund (b : Bewerber) : Bool :=
  b.waffenverbotVollziehbar || (b.verurteilungZ8 && b.verweigerungsfristZ8Laeuft)
    || b.bestraftZ9FristLaeuft || (b.tierschutzWiederholt && b.tierschutzWiederholtFristLaeuft) || b.entzogen

/-- § 64 Abs 1: Die Verweigerung (`ja`), keine Verweigerung (`nein`) oder offen. Feststehende Gründe gehen vor. -/
def verweigert (b : Bewerber) : Wertung :=
  oder (ofBool (altersgrund b || festerGrund b))
    (oder b.koerperlichUnfaehig (oder b.suchtmissbrauch (oder b.psychischKrank b.tierschutzVerabscheuungswuerdig)))

/-- § 61 Abs 3 und 7: Die Jagdkarte darf ausgestellt werden (`ja`), darf nicht (`nein`) oder ist offen. -/
def ausstellbar (b : Bewerber) : Wertung :=
  und (ofBool (b.jagdlicheEignung && b.waffenAusnahmeOk && b.haftpflichtNachgewiesen && b.abgabeEntrichtet))
    (nicht (verweigert b))

/-- § 65: Die Entziehung folgt denselben Gründen wie die Verweigerung (§ 64 sinngemäß für die Dauer des Entzugs). -/
def entziehen (b : Bewerber) : Wertung := verweigert b

/-- § 62 Z 1: Die Gastkarte nur für Jagdgäste mit Jagdkarte eines anderen Bundeslandes und Haftpflicht. -/
def gastkarte (b : Bewerber) : Bool := b.jagdkarteAnderesLand && b.haftpflichtNachgewiesen

/-- Musterperson: 30 Jahre, geeignet, Wertungen auf `nein` (kein Grund). -/
def beispiel (lebensjahre : Nat) : Bewerber where
  lebensjahre := lebensjahre
  zustimmungVertretung := false
  jagdlicheEignung := true
  abgabeEntrichtet := true
  waffenAusnahmeOk := true
  waffenverbotVollziehbar := false
  koerperlichUnfaehig := nein
  suchtmissbrauch := nein
  psychischKrank := nein
  verurteilungZ8 := false
  verweigerungsfristZ8Laeuft := false
  bestraftZ9FristLaeuft := false
  tierschutzVerabscheuungswuerdig := nein
  tierschutzWiederholt := false
  tierschutzWiederholtFristLaeuft := false
  entzogen := false
  jagdkarteAnderesLand := true
  haftpflichtNachgewiesen := true

/-- § 64 Abs 1 Z 2: Ein vollziehbares Waffenverbot verweigert, auch bei offener Sucht (Z 6). -/
theorem waffenverbot_vollziehbar_nein :
    ausstellbar { beispiel 30 with waffenverbotVollziehbar := true, suchtmissbrauch := offen } = nein := by
  decide

/-- § 64 Abs 1 Z 3: Unter 16 wird die Karte nie ausgestellt, auch mit Zustimmung. -/
theorem unter_sechzehn_nein (b : Bewerber) (h : b.lebensjahre < 16) : ausstellbar b = nein := by
  have ha : altersgrund b = true := by
    unfold altersgrund altersgrenzeNie
    simp [h]
  have hv : verweigert b = ja := by
    unfold verweigert
    simp [ha, ofBool, oder]
  unfold ausstellbar
  rw [hv]
  cases (b.jagdlicheEignung && b.waffenAusnahmeOk && b.haftpflichtNachgewiesen && b.abgabeEntrichtet) <;> rfl

/-- § 64 Abs 1 Z 3 und Z 4 an der Grenze: 15 Jahre nein, 16 Jahre ohne Zustimmung nein, mit Zustimmung ja. -/
theorem grenzen_altersgruende :
    ausstellbar (beispiel 15) = nein ∧
    ausstellbar { beispiel 16 with zustimmungVertretung := false } = nein ∧
    ausstellbar { beispiel 16 with zustimmungVertretung := true } = ja := by
  decide

/-- § 64 Abs 1 Z 4: Die Altersgrenze 18 beendet die Zustimmungsregel (17 ohne Zustimmung nein, 18 ja). -/
theorem achtzehn_ohne_zustimmung :
    ausstellbar { beispiel 17 with zustimmungVertretung := false } = nein ∧
    ausstellbar (beispiel 18) = ja := by
  decide

/-- § 64 Abs 1 Z 8: Eine Verurteilung, deren Dreijahresfrist noch läuft, verweigert, auch wenn die Sucht offen ist. -/
theorem verurteilung_schlaegt_offen :
    ausstellbar { beispiel 30 with verurteilungZ8 := true, verweigerungsfristZ8Laeuft := true, suchtmissbrauch := offen } = nein := by
  decide

/-- § 64 Abs 1 Z 8: Ist die Dreijahresfrist vorbei, verweigert die Verurteilung nicht mehr. -/
theorem verweigerung_vorbei_ja :
    ausstellbar { beispiel 30 with verurteilungZ8 := true, verweigerungsfristZ8Laeuft := false } = ja := by
  decide

/-- § 64 Abs 1 Z 10, zweiter Fall: Wiederholte Bestrafung mit laufender Dreijahresfrist verweigert. -/
theorem tierschutz_wiederholt_nein :
    ausstellbar { beispiel 30 with tierschutzWiederholt := true, tierschutzWiederholtFristLaeuft := true } = nein := by
  decide

/-- § 64 Abs 1 Z 6: Eine offene Sucht lässt die Karte offen (keine feststehende Tatsache). -/
theorem sucht_offen : ausstellbar { beispiel 30 with suchtmissbrauch := offen } = offen := by
  decide

/-- § 61 Abs 3 Z 2: Ohne jagdliche Eignung scheidet die Karte aus. -/
theorem ohne_eignung_nein : ausstellbar { beispiel 30 with jagdlicheEignung := false } = nein := by
  decide

/-- § 64 Abs 2 und Abs 1 Z 8 bis 10: Die Mindestdauer der Verweigerung ist ein Jahr, die Höchstdauer drei Jahre. -/
theorem dauer_grenzen : dauerUntergrenze = 1 ∧ dauerObergrenze = 3 ∧ dauerUntergrenze ≤ dauerObergrenze := by
  decide

/-- § 64 Abs 1 Z 11: Eine frühere Entziehung verweigert die neue Karte. -/
theorem entzogen_verweigert : ausstellbar { beispiel 30 with entzogen := true } = nein := by
  decide

/-- § 65: Die Entziehung folgt denselben Gründen wie die Verweigerung. -/
theorem entziehen_wie_verweigern (b : Bewerber) : entziehen b = verweigert b := rfl

/-- § 61 Abs 7: Ohne nachgewiesene Haftpflicht verweigert die Behörde die Karte, auch bei voller Eignung. -/
theorem ohne_haftpflicht_nein : ausstellbar { beispiel 30 with haftpflichtNachgewiesen := false } = nein := by
  decide

/-- § 62 Z 1: Ohne Jagdkarte eines anderen Bundeslandes gibt es keine Gastkarte. -/
theorem gast_ohne_jagdkarte_nein : gastkarte { beispiel 30 with jagdkarteAnderesLand := false } = false := by
  decide

/-- § 62 Z 1: Mit Jagdkarte eines anderen Bundeslandes und Haftpflicht gibt es die Gastkarte. -/
theorem gast_mit_karte_ja : gastkarte (beispiel 30) = true := by
  decide

/-- § 62 Z 1: Ohne nachgewiesene Haftpflicht gibt es keine Gastkarte. -/
theorem gast_ohne_haftpflicht_nein : gastkarte { beispiel 30 with haftpflichtNachgewiesen := false } = false := by
  decide

end AustrianLawLean.BgldJagdG.Jagdkarte
