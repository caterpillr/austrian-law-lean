import AustrianLawLean.BgldParteienfoerderung.Foerderung
import AustrianLawLean.StmkParteienfoerderung.Foerderung

/-!
# Fragen: Parteienförderung in Burgenland und Steiermark

Beispielfragen an die Module `BgldParteienfoerderung.Foerderung` und `StmkParteienfoerderung.Foerderung`. Die Antworten gelten
im Modell mit den Beträgen der Ausgangsfassung (Burgenland) beziehungsweise der Fassung 2026 (Steiermark), ohne Valorisierung und ohne
Wertsicherung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ParteienLaender

/- Beide Module haben `Ergebnis`, `jahresbetragCent` und `grenzeEingehalten`; deshalb stehen die Namen hier voll da. -/

/-- **Frage:** Im Burgenland gab es bei der letzten Landtagswahl 100.000 Wahlberechtigte. Unsere Partei hat 2.000 von 10.000 gültigen
Stimmen der Landtagsparteien erhalten. Bekommen wir jährlich 220.000 Euro vom Land (§ 2 Burgenländisches Parteien-Förderungsgesetz 2024)?
    **Antwort:** Das ist offen. Der Satz rechnet nur mit dem Ausgangsbetrag von 11 Euro je Wahlberechtigtem: 220.000 Euro. Den nach § 11
    jährlich angepassten und kundgemachten Betrag kennt das Modell nicht.
-/
theorem frage_bgld_jahresbetrag :
    BgldParteienfoerderung.anteilCent (BgldParteienfoerderung.jahresbetragCent 1100 100000) 2000 10000
      = BgldParteienfoerderung.Ergebnis.cent 22000000 := by
  decide

/-- **Frage:** Dürfen wir im Burgenland zwischen dem Stichtag und dem Wahltag 310.000 Euro für die Wahlwerbung ausgeben, davon 90.000 Euro
für Außenwerbung, alle Ausgaben hat die Partei selbst getätigt (§ 4 Abs 1 Burgenländisches Parteien-Förderungsgesetz 2024)?
    **Antwort:** Das ist offen. Mit den Ausgangsbeträgen (300.000 Euro, davon 100.000 Euro für Außenwerbung) wäre es zu viel. Maßgeblich
    sind aber die nach § 11 angepassten und kundgemachten Beträge, die das Modell nicht kennt; bei 320.000 Euro zum Beispiel wäre die Grenze
    eingehalten. Die Ausnahme für einzelne Wahlwerber (bis 5.000 Euro) betrifft Ausgaben eines Wahlwerbers für die auf seine Person
    abgestimmte Wahlwerbung. Belegt die Partei in ihrem Bericht, dass Aufwendungen nicht ausschließlich der Werbung für diese Landtagswahl
    dienen, werden sie nur anteilig eingerechnet (§ 4 Abs 2 Schlussteil; dazu gibt es keinen Satz).
-/
theorem frage_bgld_hoechstsumme :
    ¬ BgldParteienfoerderung.grenzeEingehalten 31000000 9000000 ∧
      BgldParteienfoerderung.grenzeEingehaltenMit 32000000 10000000 31000000 9000000 := by
  decide

/-- **Frage:** Unsere Partei ist im Landtag der Steiermark vertreten. Bei der letzten Landtagswahl gab es 100.000 Wahlberechtigte, drei
Landtagsparteien, und unsere Partei hat 3.000 von 10.000 gültigen Stimmen erhalten. Wie hoch ist unser Jahresbetrag für 2026
(Parteienförderungs-Verfassungsgesetz, § 3)?
    **Antwort:** Das ist offen, weil die Wertsicherung nach § 11 Abs 2 den Betrag ab 2026 ändert. Der Satz rechnet ohne Wertsicherung:
    386.000 Euro, davon 50.000 Euro Sockelbetrag und 336.000 Euro Steigerungsbetrag. Den angepassten Betrag kennt das Modell nicht.
-/
theorem frage_stmk_jahresbetrag :
    StmkParteienfoerderung.parteiJahresanteil 1270 100000 3 3000 10000
      = StmkParteienfoerderung.Ergebnis.cent 38600000 := by
  decide

/-- **Frage:** Unsere Partei hat bei einer Landtagswahl in der Steiermark nach dem 1. Jänner 2026 1.200.000 Euro für Wahlwerbung ausgegeben, nach Abzug der Ausnahmen
für einzelne Wahlwerber. Wir bekommen weiter Förderung. Müssen wir eine Geldbuße zahlen, und wie hoch ist sie (§ 15a und § 17a Parteienförderungs-Verfassungsgesetz)?
    **Antwort:** Ja. Die Ausgaben liegen 20 Prozent über der Höchstgrenze von einer Million Euro. Dann beträgt die Buße die Hälfte des
    Überschreitungsbetrags, also 100.000 Euro (§ 17a Abs 1 Z 1). Sie wird mit Bescheid festgestellt und von der nächsten Förderung abgezogen; hätte die Partei keinen Anspruch auf Förderung, wäre sie in voller Höhe zu zahlen (§ 17a Abs 2).
-/
theorem frage_stmk_busse :
    StmkParteienfoerderung.busse .landtag 120000000 = StmkParteienfoerderung.Busse.cent 10000000 ∧
      ¬ StmkParteienfoerderung.grenzeEingehalten .landtag 120000000 := by
  decide

end AustrianLawLean.Fragen.ParteienLaender
