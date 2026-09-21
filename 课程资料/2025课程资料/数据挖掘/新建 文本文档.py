
import pandas as pd
from mlxtend.frequent_patterns import apriori, association_rules

# ==========================
# 一、原始数据
# ==========================
data = {
    'Major': ['Arts', 'Arts', 'Arts', 'Appl_science', 'Appl_science', 'Science', 'Science'],
    'Status': ['Graduate', 'Graduate', 'Undergraduate', 'Graduate', 'Undergraduate', 'Graduate', 'Undergraduate'],
    'Age': ['Old', 'Old', 'Young', 'Young', 'Young', 'Old', 'Young'],
    'Gender': ['Female', 'Male', 'Female', 'Male', 'Female', 'Male', 'Female'],
    'Gpa': ['Good', 'Excellent', 'Good', 'Excellent', 'Good', 'Good', 'Good'],
    'Count': [80, 50, 120, 140, 80, 180, 120]
}
df = pd.DataFrame(data)

# ==========================
# 二、按 Count 展开（体现频数）
# ==========================
df_expanded = df.loc[df.index.repeat(df['Count'])].drop('Count', axis=1)

# ==========================
# 三、独热编码
# ==========================
df_encoded = pd.get_dummies(df_expanded)

# ==========================
# 四、Apriori算法
# ==========================
frequent_itemsets = apriori(df_encoded, min_support=0.2, use_colnames=True)

# ==========================
# 五、生成关联规则
# ==========================
rules = association_rules(frequent_itemsets, metric="confidence", min_threshold=0.75)

# ==========================
# 六、筛选：只保留左边含Age_ 且右边只有1个属性的规则
# ==========================
# ==========================
# 六、筛选：符合模板 P∧Q∧Age ⇒ T
# ==========================
valid_targets = {'Major', 'Status', 'Gender','Gpa'}

def match_template(row):
    left = row['antecedents']
    right = row['consequents']
    # 条件1：前件中必须包含 Age
    if not any('Age_' in i for i in left):
        return False
    # 条件2：前件必须是3个属性（P,Q,Age）
    if len(left) != 3:
        return False
    # 条件3：右件只有1个属性，且来自指定集合
    if len(right) != 1:
        return False
    right_attr = list(right)[0].split('_')[0]
    return right_attr in valid_targets

rules_filtered = rules[rules.apply(match_template, axis=1)]


# ==========================
# 七、整理输出
# ==========================
rules_filtered = rules_filtered[['antecedents', 'consequents', 'support', 'confidence']].sort_values(
    by='support', ascending=False
)

print("\n=== 强关联规则（模板：P∧Q∧Age ⇒ T，支持度≥0.2，置信度≥0.75） ===")
for _, row in rules_filtered.iterrows():
    left = ', '.join(sorted(row['antecedents']))
    right = ', '.join(sorted(row['consequents']))
    print(f"{left}  ==>  {right}   [support={row['support']:.4f}, confidence={row['confidence']:.4f}]")
