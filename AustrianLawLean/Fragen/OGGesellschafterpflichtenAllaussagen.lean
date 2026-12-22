import AustrianLawLean.UGB.OGGesellschafterpflichtenAllaussagen

/-!
# Fragen: Pflichten der Gesellschafter einer offenen Gesellschaft (§§ 110 bis 113 UGB)

Beispielfragen an das Modul `UGB.OGGesellschafterpflichtenAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von `UGB.OGGesellschafterpflichten`; Fassung vom
16. Dezember 2026); Rundung der Zinsen und Zählweise der Zinstage sind dort Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OGGesellschafterpflichtenAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.UGB.OGGesellschafterpflichten
open AustrianLawLean.UGB.OGGesellschafterpflichtenAllaussagen

/-- **Frage:** Ich bin Gesellschafter einer offenen Gesellschaft und habe bei der Geschäftsführung unmittelbar einen Verlust erlitten. Ob der Verlust mit einer Gefahr „untrennbar verbunden“ war, ist streitig. Hängt mein Ersatzanspruch an diesem Streit?
**Antwort:** Nein, im Modell nicht. Der Anspruch aus § 110 Abs 1 besteht in Höhe des Verlusts, sobald der Verlust unmittelbar durch die Geschäftsführung entstanden ist, gleich wie die
Wertung zur untrennbaren Gefahr ausgeht (`verlustersatz_unmittelbar`, für jeden Betrag und jede Wertung). Nur wenn der Verlust nicht unmittelbar entstanden ist, hängt der Anspruch an dieser Wertung. -/
theorem frage_verlust_unmittelbar :
    (∀ (b : Nat) (g : Wertung.Wertung), verlustersatz b true g = .besteht b) ∧
    verlustersatz 900 true .offen = .besteht 900 ∧ verlustersatz 900 false .offen = .offen :=
  ⟨verlustersatz_unmittelbar, by decide, by decide⟩

/-- **Frage:** Ein Mitgesellschafter hat seine Einlage verspätet eingezahlt. Wir haben die Zinsen für die ersten zehn Tage und für die weiteren zehn Tage getrennt berechnet und
abgerundet. Kann die Summe höher sein als die Zinsen für die zwanzig Tage in einem Rechenschritt?
**Antwort:** Nein. Im Modell (Zinssatz als Eingabe, 365 Tage je Jahr, Abrunden auf ganze Cent; das Gesetz sagt zur Rundung nichts) ist die Summe der getrennt gerechneten Zinsen nie höher als
die Zinsen für den ganzen Zeitraum und um höchstens einen Cent niedriger (`zinsen_teilung`, für jedes Kapital und jeden Satz). Beispiel: 100 000 Cent zu 4 % für einen Tag: 10 Cent;
für zwei Tage in einem Schritt 21 Cent, getrennt 10 + 10 = 20 Cent. -/
theorem frage_zinsen_teilen :
    (∀ (k b t₁ t₂ : Nat), zinsen k b t₁ + zinsen k b t₂ ≤ zinsen k b (t₁ + t₂) ∧ zinsen k b (t₁ + t₂) ≤ zinsen k b t₁ + zinsen k b t₂ + 1) ∧
    zinsen 100000 400 1 + zinsen 100000 400 1 = 20 ∧ zinsen 100000 400 2 = 21 :=
  ⟨zinsen_teilung, by decide, by decide⟩

/-- **Frage:** Ein Gesellschafter will im Geschäftszweig der Gesellschaft ein Geschäft für sich machen. Die anderen wussten bei Gründung, dass er an einer anderen gleichartigen Gesellschaft
als unbeschränkt haftender Gesellschafter beteiligt ist, und haben die Aufgabe dieser Beteiligung nicht ausdrücklich bedungen. Gilt seine Einwilligung damit auch für das Geschäft im Geschäftszweig?
**Antwort:** Nein. Die Fiktion des § 112 Abs 3 gilt nach dem Wortlaut nur für die „Teilnahme an einer anderen Gesellschaft“. Für das Geschäft im Geschäftszweig entscheidet im Modell allein die
Einwilligung aller (`einwilligung_geschaeftszweig`); ohne sie ist das Geschäft verboten, die Teilnahme dagegen als eingewilligt anzusehen (`einwilligung_fiktion_nur_teilnahme`). -/
theorem frage_fiktion_geschaeftszweig :
    (∀ e : Einwilligung, einwilligungErteilt .geschaeftImGeschaeftszweig e = e.erteiltVonAllen) ∧
    wettbewerbsverbot .geschaeftImGeschaeftszweig ⟨false, true, false⟩ = .verboten ∧
    wettbewerbsverbot (.teilnahmeAnGleichartigerGesellschaft true) ⟨false, true, false⟩ = .durchEinwilligungErlaubt :=
  ⟨einwilligung_geschaeftszweig, by decide, by decide⟩

/-- **Frage:** Der Anspruch aus § 113 gegen einen Gesellschafter ist vor mehr als fünf Jahren entstanden (das Fristende, nötigenfalls auf den nächsten Werktag verschoben, ist verstrichen); die übrigen
Gesellschafter erfahren erst jetzt davon. Kann der Anspruch noch geltend gemacht werden, weil die Dreimonatsfrist erst mit der Kenntnis zu laufen beginnt?
**Antwort:** Nein. Die Fünfjahresfrist gilt „ohne Rücksicht auf diese Kenntnis“: Ist sie abgelaufen (mit dem Fristende des Zivilrechts), ist der Anspruch im Modell verjährt, gleich ob und wann Kenntnis erlangt wurde
(`verjaehrung_langfrist_ohne_kenntnis`). Beispiel: Entstehung am 1. 3. 2026, Kenntnis am 1. 2. 2031: Am 4. 3. 2031 ist der Anspruch verjährt (das Fristende, Samstag 1. 3. 2031, rückt im Modell nach § 903 Satz 3 ABGB und OGH RS0017550 auf Montag 3. 3.; dass das beim Samstag auch für eine Verjährung gilt, führt der Kopf von `UGB.OGGesellschafterpflichten` als Annahme). -/
theorem frage_verjaehrung_fuenf_jahre :
    (∀ (e : Datum) (k : Option Datum) (t : Datum), fristAbgelaufen (langfristEnde e) t = .ja →
      verjaehrungNachP113 .nachParagraph113 e k t = some .ja) ∧
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 3, 1⟩ (some ⟨2031, 2, 1⟩) ⟨2031, 3, 4⟩ = some .ja :=
  ⟨verjaehrung_langfrist_ohne_kenntnis, by decide +kernel⟩

end AustrianLawLean.Fragen.OGGesellschafterpflichtenAllaussagen
