-- Bulk import scores and comments
-- Fix: submit_count stays 1 (not incremented)

BEGIN;

-- 景博 (ID: 6003122097)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003122097', 94, '学生深入理解Revit项目与图元的核心概念，能清晰阐述“一处修改、处处更新”的BIM机制。项目信息、项目参数、对象样式等设置完整规范，图形显示和视图样板应用得当。界面操作极为熟练，能够主动探索过滤器等高级功能。实验报告逻辑清晰，体现了良好的建筑信息建模素养。建议在今后的设计中进一步发挥参数化关联优势。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 94, comment = '学生深入理解Revit项目与图元的核心概念，能清晰阐述“一处修改、处处更新”的BIM机制。项目信息、项目参数、对象样式等设置完整规范，图形显示和视图样板应用得当。界面操作极为熟练，能够主动探索过滤器等高级功能。实验报告逻辑清晰，体现了良好的建筑信息建模素养。建议在今后的设计中进一步发挥参数化关联优势。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003122097', 93, '学生能够灵活设置工作平面，熟练掌握拾取平面、拾取线等多种方式。模型线样式选择合理，连续绘制与单段线操作精准。模型文字创建规范，深度与材质设置符合设计要求。对齐、移动、旋转等修改命令运用娴熟，组的创建与编辑操作规范，能够正确将组转换为链接模型。实验成果具有示范性。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 93, comment = '学生能够灵活设置工作平面，熟练掌握拾取平面、拾取线等多种方式。模型线样式选择合理，连续绘制与单段线操作精准。模型文字创建规范，深度与材质设置符合设计要求。对齐、移动、旋转等修改命令运用娴熟，组的创建与编辑操作规范，能够正确将组转换为链接模型。实验成果具有示范性。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003122097', 96, '学生深刻理解系统族、可载入族、内建族的区别，能够根据设计需求合理选择族样板。窗标记族的创建过程规范，符号线绘制精准，可见性设置合理。拉伸、旋转、放样、融合、放样融合等三维模型族的创建操作熟练，几何形状控制准确，参数化驱动测试通过。族参数添加和管理科学，族类型新建规范。实验成果具有示范性。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 96, comment = '学生深刻理解系统族、可载入族、内建族的区别，能够根据设计需求合理选择族样板。窗标记族的创建过程规范，符号线绘制精准，可见性设置合理。拉伸、旋转、放样、融合、放样融合等三维模型族的创建操作熟练，几何形状控制准确，参数化驱动测试通过。族参数添加和管理科学，族类型新建规范。实验成果具有示范性。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003122097', 93, '学生深入理解概念体量的设计流程，能够熟练创建内建体量和可载入体量族。拉伸、旋转、放样、融合、放样融合等形状创建命令运用精准，空心形状的切割操作规范。体量面创建墙、楼板、屋顶、幕墙系统等操作正确，体量楼层自动切割和更新设置合理。实验成果具有创新性和示范性。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 93, comment = '学生深入理解概念体量的设计流程，能够熟练创建内建体量和可载入体量族。拉伸、旋转、放样、融合、放样融合等形状创建命令运用精准，空心形状的切割操作规范。体量面创建墙、楼板、屋顶、幕墙系统等操作正确，体量楼层自动切割和更新设置合理。实验成果具有创新性和示范性。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003122097', 93, '学生熟练掌握标高和轴网的创建与修改方法。绘制标高时能够正确选择“C_上标高+层标”类型，选项栏中“创建平面视图”勾选合理。轴网绘制中双标头类型选择正确，临时尺寸标注调整精准，附加轴线的创建和编号修改规范。阵列和复制命令应用熟练，整体操作无差错，实验成果具有示范性。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 93, comment = '学生熟练掌握标高和轴网的创建与修改方法。绘制标高时能够正确选择“C_上标高+层标”类型，选项栏中“创建平面视图”勾选合理。轴网绘制中双标头类型选择正确，临时尺寸标注调整精准，附加轴线的创建和编号修改规范。阵列和复制命令应用熟练，整体操作无差错，实验成果具有示范性。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003122097', 95, '学生能够清晰区分结构柱和建筑柱，并能独立创建300×300mm结构柱和350×350mm建筑柱。柱的放置方法全面掌握，尤其熟练使用“在轴网上”和“在柱上”创建方式。梁的绘制和沿轴线创建操作规范，梁系统的自动创建、边界编辑和参数化控制精准。实验成果具有示范性。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 95, comment = '学生能够清晰区分结构柱和建筑柱，并能独立创建300×300mm结构柱和350×350mm建筑柱。柱的放置方法全面掌握，尤其熟练使用“在轴网上”和“在柱上”创建方式。梁的绘制和沿轴线创建操作规范，梁系统的自动创建、边界编辑和参数化控制精准。实验成果具有示范性。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003122097', 92, '学生能够熟练创建基本墙体，墙的类型选择（外保温墙350mm复合墙）准确，高度和定位线设置规范。幕墙的创建中，能够正确选择店面、铝合金明框玻璃等类型，幕墙网格的全部分段和单段添加操作精准。幕墙竖挺的创建规范，L形角竖挺和矩形竖挺应用得当。墙饰条和分隔条的创建与编辑操作熟练。实验成果具有示范性。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 92, comment = '学生能够熟练创建基本墙体，墙的类型选择（外保温墙350mm复合墙）准确，高度和定位线设置规范。幕墙的创建中，能够正确选择店面、铝合金明框玻璃等类型，幕墙网格的全部分段和单段添加操作精准。幕墙竖挺的创建规范，L形角竖挺和矩形竖挺应用得当。墙饰条和分隔条的创建与编辑操作熟练。实验成果具有示范性。',
    submit_count = 1, updated_at = now();


-- 钟文杰 (ID: 6003123013)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123013', 97, '学生对Revit软件界面各组件（功能区、属性选项板、项目浏览器等）掌握精准，系统设置中的常规、图形、硬件等选项配置合理。项目单位与材质设置符合出图标准，可见性/图形控制运用灵活。实验成果规范，能够独立解决设置过程中出现的问题。综合能力突出，已达到优秀水平。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '学生对Revit软件界面各组件（功能区、属性选项板、项目浏览器等）掌握精准，系统设置中的常规、图形、硬件等选项配置合理。项目单位与材质设置符合出图标准，可见性/图形控制运用灵活。实验成果规范，能够独立解决设置过程中出现的问题。综合能力突出，已达到优秀水平。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123013', 97, '学生对工作平面查看器的使用非常熟练，能够在不同视图间快速切换。模型线绘制中链选项和临时尺寸标注应用得当。阵列、镜像、缩放等命令操作精准，无参数错误。模型组的创建、添加和删除图元操作规范，附着详图组的概念理解清晰。综合能力突出。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '学生对工作平面查看器的使用非常熟练，能够在不同视图间快速切换。模型线绘制中链选项和临时尺寸标注应用得当。阵列、镜像、缩放等命令操作精准，无参数错误。模型组的创建、添加和删除图元操作规范，附着详图组的概念理解清晰。综合能力突出。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123013', 96, '学生在族创建前能够从尺寸规格、建模详细程度、族原点、主体等方面进行合理规划。窗标记族的平面符号线和剖面符号线锁定操作精准，可见性设置区分了不同详细程度。放样融合命令使用娴熟，路径和轮廓绘制无误。族子类别创建规范，对象样式设置合理。整体表现优秀。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 96, comment = '学生在族创建前能够从尺寸规格、建模详细程度、族原点、主体等方面进行合理规划。窗标记族的平面符号线和剖面符号线锁定操作精准，可见性设置区分了不同详细程度。放样融合命令使用娴熟，路径和轮廓绘制无误。族子类别创建规范，对象样式设置合理。整体表现优秀。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123013', 93, '学生在体量编辑中能够灵活使用编辑形状轮廓和透视模式编辑功能。分割路径和表面的操作熟练，能够为幕墙系统创建合理的网格布局。体量模型的可见性和显示设置得当，体量楼层的标高匹配准确。整体表现优秀，展现了较强的概念设计能力。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 93, comment = '学生在体量编辑中能够灵活使用编辑形状轮廓和透视模式编辑功能。分割路径和表面的操作熟练，能够为幕墙系统创建合理的网格布局。体量模型的可见性和显示设置得当，体量楼层的标高匹配准确。整体表现优秀，展现了较强的概念设计能力。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123013', 97, '学生对标高工具的理解深刻，能够独立使用拾取线、阵列等多种方式快速创建标高。轴网的开间尺寸通过临时尺寸标注精确控制，附加轴线的距离设置合理，编号格式规范（如1/1、1/5等）。实验过程中未出现任何错误，报告清晰详细。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '学生对标高工具的理解深刻，能够独立使用拾取线、阵列等多种方式快速创建标高。轴网的开间尺寸通过临时尺寸标注精确控制，附加轴线的距离设置合理，编号格式规范（如1/1、1/5等）。实验过程中未出现任何错误，报告清晰详细。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123013', 96, '学生对结构柱的高度设置理解深刻，能够灵活使用“高度”和“深度”两种方式。梁系统创建中布局规则的设置科学，固定数量参数调整得当。梁系统的“3D”选项和坡度设置应用正确，能够创建三维梁系统。实验报告详实，体现了高水平结构建模能力。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 96, comment = '学生对结构柱的高度设置理解深刻，能够灵活使用“高度”和“深度”两种方式。梁系统创建中布局规则的设置科学，固定数量参数调整得当。梁系统的“3D”选项和坡度设置应用正确，能够创建三维梁系统。实验报告详实，体现了高水平结构建模能力。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123013', 97, '学生对墙体的绘制工具掌握全面，能够使用直线、矩形、圆形等多种工具快速创建复杂墙体布局。幕墙网格的“全部分段”操作中网格间距控制精准，竖挺的类型选择和安装位置正确。墙饰条轮廓设置规范，分隔条的位置和间距合理。整体表现优秀。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '学生对墙体的绘制工具掌握全面，能够使用直线、矩形、圆形等多种工具快速创建复杂墙体布局。幕墙网格的“全部分段”操作中网格间距控制精准，竖挺的类型选择和安装位置正确。墙饰条轮廓设置规范，分隔条的位置和间距合理。整体表现优秀。',
    submit_count = 1, updated_at = now();


-- 葛邦丞 (ID: 6003123017)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123017', 97, '学生不仅完成了所有绘图环境设置，还能理解各设置项的实际意义。尤其在“检查拼写”、“SteeringWheels”、“ViewCube”等细节设置上操作规范，无明显疏漏。项目信息填写完整，能量设置参数选择合理。实验报告图文并茂，展现了良好的自主学习能力和专业素养。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '学生不仅完成了所有绘图环境设置，还能理解各设置项的实际意义。尤其在“检查拼写”、“SteeringWheels”、“ViewCube”等细节设置上操作规范，无明显疏漏。项目信息填写完整，能量设置参数选择合理。实验报告图文并茂，展现了良好的自主学习能力和专业素养。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123017', 90, '实验过程中表现出极强的空间思维能力，工作平面设置准确无误。模型文字的放置位置和角度调整合理，材质参数设置细致。偏移、修剪/延伸、拆分图元等命令使用高效。组的编辑中能够正确设置“参照标高”和“原点标高偏移”，实验结果完美。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 90, comment = '实验过程中表现出极强的空间思维能力，工作平面设置准确无误。模型文字的放置位置和角度调整合理，材质参数设置细致。偏移、修剪/延伸、拆分图元等命令使用高效。组的编辑中能够正确设置“参照标高”和“原点标高偏移”，实验结果完美。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123017', 96, '族编辑器的使用极为熟练，能够独立完成复杂三维族的创建。拉伸和融合命令中轮廓绘制精确，拉伸起点和终点设置科学。旋转族的轴线和角度控制精准。族的可见性和详细程度管理得当，族载入项目后显示正常。实验报告详实，体现了高水平族制作能力。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 96, comment = '族编辑器的使用极为熟练，能够独立完成复杂三维族的创建。拉伸和融合命令中轮廓绘制精确，拉伸起点和终点设置科学。旋转族的轴线和角度控制精准。族的可见性和详细程度管理得当，族载入项目后显示正常。实验报告详实，体现了高水平族制作能力。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123017', 95, '体量族的基本概念理解深刻，能够根据设计意图快速创建复杂体量形状。放样融合命令在体量中的应用娴熟，空心形状精确切割实体。体量面创建结构构件时，参数设置科学，构件类型选择合理。实验报告详实，图文并茂。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 95, comment = '体量族的基本概念理解深刻，能够根据设计意图快速创建复杂体量形状。放样融合命令在体量中的应用娴熟，空心形状精确切割实体。体量面创建结构构件时，参数设置科学，构件类型选择合理。实验报告详实，图文并茂。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123017', 95, '标高创建中能够正确设置偏移量和平面视图类型。轴网绘制时能够捕捉端点对齐虚线，确保轴线平直。附加轴线的创建方法灵活，手工绘制和复制方法均能熟练运用。轴网标头的位置调整和锁定操作规范，整体表现优秀。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 95, comment = '标高创建中能够正确设置偏移量和平面视图类型。轴网绘制时能够捕捉端点对齐虚线，确保轴线平直。附加轴线的创建方法灵活，手工绘制和复制方法均能熟练运用。轴网标头的位置调整和锁定操作规范，整体表现优秀。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123017', 94, '结构柱的复制、阵列、镜像操作娴熟，柱的旋转方向控制精准。梁的放置平面和结构用途设置规范，梁系统的支座拾取准确。梁系统的编辑边界操作中，修剪和延伸命令应用得当。整体表现优秀，无可挑剔。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 94, comment = '结构柱的复制、阵列、镜像操作娴熟，柱的旋转方向控制精准。梁的放置平面和结构用途设置规范，梁系统的支座拾取准确。梁系统的编辑边界操作中，修剪和延伸命令应用得当。整体表现优秀，无可挑剔。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123017', 97, '实验过程中能够灵活运用墙体的修剪、延伸、移动等修改命令。幕墙嵌板的替换和编辑操作熟练，幕墙竖挺的“单段网格线”应用中能够精确选择线段。墙饰条的路径绘制和偏移控制精准。实验报告详实，体现了高水平建模能力。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '实验过程中能够灵活运用墙体的修剪、延伸、移动等修改命令。幕墙嵌板的替换和编辑操作熟练，幕墙竖挺的“单段网格线”应用中能够精确选择线段。墙饰条的路径绘制和偏移控制精准。实验报告详实，体现了高水平建模能力。',
    submit_count = 1, updated_at = now();


-- 张杰鑫 (ID: 6003123042)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123042', 95, '学生对Revit与传统CAD的区别理解深刻，能够在实验中主动应用BIM设计理念。项目参数与全局参数设置逻辑清晰，过滤器的创建和使用较为娴熟。图形显示设置和视图样板保存操作规范，成果具有示范性。建议在今后复杂项目中保持这种严谨态度。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 95, comment = '学生对Revit与传统CAD的区别理解深刻，能够在实验中主动应用BIM设计理念。项目参数与全局参数设置逻辑清晰，过滤器的创建和使用较为娴熟。图形显示设置和视图样板保存操作规范，成果具有示范性。建议在今后复杂项目中保持这种严谨态度。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123042', 97, '学生不仅完成了所有修改命令的练习，还能结合实际设计需求灵活组合使用。模型线的线样式自定义合理。阵列命令中的数量和间距控制精准。组的复制和阵列操作流畅，能够将组快速应用于标准户型布局。实验报告详实，体现了高水平BIM应用能力。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '学生不仅完成了所有修改命令的练习，还能结合实际设计需求灵活组合使用。模型线的线样式自定义合理。阵列命令中的数量和间距控制精准。组的复制和阵列操作流畅，能够将组快速应用于标准户型布局。实验报告详实，体现了高水平BIM应用能力。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123042', 95, '学生对族参数的添加和修改操作规范，能够正确设置实例参数和类型参数。窗标记族的族类别和族参数中“总是垂直”和“共享”勾选正确。放样命令的路径绘制和轮廓选择准确无误。族的新建类型操作中，宽度、深度等参数设置合理。成果优秀。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 95, comment = '学生对族参数的添加和修改操作规范，能够正确设置实例参数和类型参数。窗标记族的族类别和族参数中“总是垂直”和“共享”勾选正确。放样命令的路径绘制和轮廓选择准确无误。族的新建类型操作中，宽度、深度等参数设置合理。成果优秀。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123042', 93, '学生能够独立完成从体量创建到建筑构件生成的全流程。体量模型的旋转和放样操作规范，体量楼层的创建和更新自动化设置正确。在体量面创建幕墙系统中，网格和竖挺的参数化控制精准。实验成果质量极高。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 93, comment = '学生能够独立完成从体量创建到建筑构件生成的全流程。体量模型的旋转和放样操作规范，体量楼层的创建和更新自动化设置正确。在体量面创建幕墙系统中，网格和竖挺的参数化控制精准。实验成果质量极高。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123042', 91, '学生不仅完成了指导书要求的标高和轴网创建，还能根据实际项目需求调整标高层高和轴网间距。阵列命令创建多个标高时参数设置准确。轴网的复制和镜像操作规范，附加轴线的编号自动排序功能使用正确。实验成果质量高。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 91, comment = '学生不仅完成了指导书要求的标高和轴网创建，还能根据实际项目需求调整标高层高和轴网间距。阵列命令创建多个标高时参数设置准确。轴网的复制和镜像操作规范，附加轴线的编号自动排序功能使用正确。实验成果质量高。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123042', 97, '学生不仅完成了所有结构构件的创建，还能优化梁系统的布局规则，如根据跨度调整次梁数量。结构柱的类型复制和参数设置规范，柱的宽度和深度参数输入准确。梁系统的可见性和详细程度控制合理。实验成果质量高。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '学生不仅完成了所有结构构件的创建，还能优化梁系统的布局规则，如根据跨度调整次梁数量。结构柱的类型复制和参数设置规范，柱的宽度和深度参数输入准确。梁系统的可见性和详细程度控制合理。实验成果质量高。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123042', 97, '学生不仅完成了墙体与幕墙的创建，还能优化幕墙网格的布局以满足立面设计需求。幕墙的自动网格布置和手工调整结合得当。墙体的复合构造层理解深刻，能够正确设置各层材料和厚度。墙饰条和分隔条的应用提升了模型细节。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '学生不仅完成了墙体与幕墙的创建，还能优化幕墙网格的布局以满足立面设计需求。幕墙的自动网格布置和手工调整结合得当。墙体的复合构造层理解深刻，能够正确设置各层材料和厚度。墙饰条和分隔条的应用提升了模型细节。',
    submit_count = 1, updated_at = now();


-- 丁梓轩 (ID: 6003123053)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123053', 92, '实验完成度高，所有系统设置和项目设置均按指导书要求完成且无差错。学生对“族”与“图元”的关系把握准确，对象样式中的线宽、线颜色设置合理。可见性/图形控制能够结合视图样板灵活应用。报告内容详实，反映了扎实的基本功。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 92, comment = '实验完成度高，所有系统设置和项目设置均按指导书要求完成且无差错。学生对“族”与“图元”的关系把握准确，对象样式中的线宽、线颜色设置合理。可见性/图形控制能够结合视图样板灵活应用。报告内容详实，反映了扎实的基本功。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123053', 95, '学生对图元修改命令的掌握达到熟练程度，尤其是在移动和旋转命令中能够精确捕捉参照点。模型文字的三维效果逼真，深度参数设置科学。组的编辑中“添加”和“删除”操作无误，且能够理解模型组与详图组的区别。整体表现优秀。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 95, comment = '学生对图元修改命令的掌握达到熟练程度，尤其是在移动和旋转命令中能够精确捕捉参照点。模型文字的三维效果逼真，深度参数设置科学。组的编辑中“添加”和“删除”操作无误，且能够理解模型组与详图组的区别。整体表现优秀。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123053', 90, '实验过程中能够主动测试族的参数化性能，修改高度、宽度参数后族几何图形和符号线正确更新。融合命令中两个轮廓的对齐控制精准。放样融合命令的路径拐角处处理得当。族文件的保存和管理规范，命名清晰。综合能力突出。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 90, comment = '实验过程中能够主动测试族的参数化性能，修改高度、宽度参数后族几何图形和符号线正确更新。融合命令中两个轮廓的对齐控制精准。放样融合命令的路径拐角处处理得当。族文件的保存和管理规范，命名清晰。综合能力突出。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123053', 91, '实验过程中表现出极强的空间想象能力，体量模型的表面创建和编辑操作流畅。透视模式中相机位置和目标点调整得当，视图裁剪设置合理。分割路径命令用于创建异形曲面效果良好。整体表现优秀，值得肯定。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 91, comment = '实验过程中表现出极强的空间想象能力，体量模型的表面创建和编辑操作流畅。透视模式中相机位置和目标点调整得当，视图裁剪设置合理。分割路径命令用于创建异形曲面效果良好。整体表现优秀，值得肯定。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123053', 97, '实验过程中表现出极强的空间布局能力，轴网的开间和进深设置合理，符合建筑模数要求。标高与平面视图的对应关系设置正确。临时尺寸标注的输入精准，轴网标头的对齐和拖拽操作流畅。整体表现优秀，值得肯定。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '实验过程中表现出极强的空间布局能力，轴网的开间和进深设置合理，符合建筑模数要求。标高与平面视图的对应关系设置正确。临时尺寸标注的输入精准，轴网标头的对齐和拖拽操作流畅。整体表现优秀，值得肯定。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123053', 94, '实验过程中表现出极强的结构逻辑思维能力，梁系统的自动创建中能够根据主梁位置合理生成次梁。结构柱的在轴网上放置操作快速准确。梁系统的“立面”偏移设置正确，确保梁与楼板的对齐。综合能力突出。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 94, comment = '实验过程中表现出极强的结构逻辑思维能力，梁系统的自动创建中能够根据主梁位置合理生成次梁。结构柱的在轴网上放置操作快速准确。梁系统的“立面”偏移设置正确，确保梁与楼板的对齐。综合能力突出。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123053', 97, '学生对幕墙系统的理解深入，能够根据建筑立面要求创建不同类型的幕墙。幕墙网格的添加和删除操作灵活，竖挺的角部处理规范。墙体的定位线设置（面层面、核心层等）准确，墙体连接处修剪整齐。实验成果质量极高。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '学生对幕墙系统的理解深入，能够根据建筑立面要求创建不同类型的幕墙。幕墙网格的添加和删除操作灵活，竖挺的角部处理规范。墙体的定位线设置（面层面、核心层等）准确，墙体连接处修剪整齐。实验成果质量极高。',
    submit_count = 1, updated_at = now();


-- 潘章权 (ID: 6003123070)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123070', 97, '学生能够独立完成从软件界面熟悉到完整绘图环境配置的全流程。在硬件设置和渲染设置中根据电脑配置进行了优化调整。项目浏览器组织规范，图元属性理解透彻。实验过程中未出现明显错误，表现出优秀的信息建模能力。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 97, comment = '学生能够独立完成从软件界面熟悉到完整绘图环境配置的全流程。在硬件设置和渲染设置中根据电脑配置进行了优化调整。项目浏览器组织规范，图元属性理解透彻。实验过程中未出现明显错误，表现出优秀的信息建模能力。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123070', 94, '工作平面设置方法掌握全面，能够根据不同的绘制需求选择“名称”、“拾取一个平面”或“拾取线”方式。模型线的连续绘制和单段绘制切换自如。对齐和镜像命令在复杂图元编辑中应用得当。组的转换操作规范，实验成果质量高。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 94, comment = '工作平面设置方法掌握全面，能够根据不同的绘制需求选择“名称”、“拾取一个平面”或“拾取线”方式。模型线的连续绘制和单段绘制切换自如。对齐和镜像命令在复杂图元编辑中应用得当。组的转换操作规范，实验成果质量高。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123070', 96, '学生不仅完成了所有族的创建任务，还能对族进行优化，如添加公式控制参数间的逻辑关系。窗标记族的符号线锁定到参照平面，确保参数变化时符号线正确跟随。族的共享参数设置正确，嵌套族应用合理。实验成果质量极高。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 96, comment = '学生不仅完成了所有族的创建任务，还能对族进行优化，如添加公式控制参数间的逻辑关系。窗标记族的符号线锁定到参照平面，确保参数变化时符号线正确跟随。族的共享参数设置正确，嵌套族应用合理。实验成果质量极高。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123070', 96, '学生对体量族与项目文件的关联理解透彻，能够正确连接多个体量并生成统一的建筑构件。体量楼层的标高创建与项目标高同步，体量模型参数化调整后楼层自动更新。实验成果完整，具有实用价值。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 96, comment = '学生对体量族与项目文件的关联理解透彻，能够正确连接多个体量并生成统一的建筑构件。体量楼层的标高创建与项目标高同步，体量模型参数化调整后楼层自动更新。实验成果完整，具有实用价值。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123070', 95, '学生对标高和轴网的关联性理解透彻，能够正确设置标高与轴网的锁定关系。标高的复制和阵列操作中能够避免重复标高的产生。附加轴线的距离控制精准，编号修改无误。实验报告详实，图文并茂。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 95, comment = '学生对标高和轴网的关联性理解透彻，能够正确设置标高与轴网的锁定关系。标高的复制和阵列操作中能够避免重复标高的产生。附加轴线的距离控制精准，编号修改无误。实验报告详实，图文并茂。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123070', 96, '学生对梁系统的参数化编辑掌握熟练，能够通过实例属性调整梁系统的“3D”和“工作平面”参数。结构柱的放置后旋转功能应用正确。梁的绘制中“三维捕捉”选项使用得当。实验成果完整，具有实用价值。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 96, comment = '学生对梁系统的参数化编辑掌握熟练，能够通过实例属性调整梁系统的“3D”和“工作平面”参数。结构柱的放置后旋转功能应用正确。梁的绘制中“三维捕捉”选项使用得当。实验成果完整，具有实用价值。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123070', 91, '实验过程中表现出极强的空间造型能力，弧形墙和圆形墙的创建规范。幕墙的绘制和编辑操作流畅，幕墙嵌板的材质设置合理。墙饰条和分隔条能够沿墙体路径精确布置。综合能力突出，优秀。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 91, comment = '实验过程中表现出极强的空间造型能力，弧形墙和圆形墙的创建规范。幕墙的绘制和编辑操作流畅，幕墙嵌板的材质设置合理。墙饰条和分隔条能够沿墙体路径精确布置。综合能力突出，优秀。',
    submit_count = 1, updated_at = now();


-- 杨逍 (ID: 6003123077)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123077', 84, '学生能够正确完成大部分系统设置和项目设置，项目信息填写基本完整。对图元属性的理解较为清晰，界面操作流畅。但在过滤器的创建和应用上略显生疏，对象样式中个别线宽设置不够规范。整体实验成果良好，建议加强过滤器的练习。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 84, comment = '学生能够正确完成大部分系统设置和项目设置，项目信息填写基本完整。对图元属性的理解较为清晰，界面操作流畅。但在过滤器的创建和应用上略显生疏，对象样式中个别线宽设置不够规范。整体实验成果良好，建议加强过滤器的练习。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123077', 81, '学生能够正确设置工作平面并完成模型线绘制，模型文字创建基本规范。对齐、移动命令操作熟练，但在阵列命令中“移动到”选项理解不够，导致间距设置偏差。组的创建和编辑基本正确，但将组转换为链接模型时出现小错误。总体达到良好水平。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 81, comment = '学生能够正确设置工作平面并完成模型线绘制，模型文字创建基本规范。对齐、移动命令操作熟练，但在阵列命令中“移动到”选项理解不够，导致间距设置偏差。组的创建和编辑基本正确，但将组转换为链接模型时出现小错误。总体达到良好水平。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123077', 85, '学生能够正确选择族样板并完成族类别设置。窗标记族的基本结构合理，符号线绘制规范，但平面符号线和剖面符号线的可见性设置中存在遗漏。拉伸和融合命令使用正确，但放样命令的轮廓绘制不够精确。族参数添加基本正确，但未测试参数变化。整体良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 85, comment = '学生能够正确选择族样板并完成族类别设置。窗标记族的基本结构合理，符号线绘制规范，但平面符号线和剖面符号线的可见性设置中存在遗漏。拉伸和融合命令使用正确，但放样命令的轮廓绘制不够精确。族参数添加基本正确，但未测试参数变化。整体良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123077', 86, '学生能够正确创建内建体量并完成体量模型的拉伸和旋转。体量面创建墙和楼板操作基本正确，但在体量楼层的自动切割设置中存在标高选择错误。空心形状的切割操作完成，但切割位置不够精确。整体良好，有提升空间。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 86, comment = '学生能够正确创建内建体量并完成体量模型的拉伸和旋转。体量面创建墙和楼板操作基本正确，但在体量楼层的自动切割设置中存在标高选择错误。空心形状的切割操作完成，但切割位置不够精确。整体良好，有提升空间。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123077', 84, '学生能够正确使用标高工具创建新标高，标高类型选择合理。轴网绘制基本规范，能够完成起始轴线和附加轴线的创建。但在临时尺寸标注调整中存在输入误差，导致轴网间距不精确。阵列创建标高时数量设置正确但间距错误。总体良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 84, comment = '学生能够正确使用标高工具创建新标高，标高类型选择合理。轴网绘制基本规范，能够完成起始轴线和附加轴线的创建。但在临时尺寸标注调整中存在输入误差，导致轴网间距不精确。阵列创建标高时数量设置正确但间距错误。总体良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123077', 81, '学生能够正确创建结构柱和建筑柱，柱的类型复制操作规范。梁的绘制基本正确，但在沿轴线创建梁时轴线选择错误。梁系统的自动创建完成，但布局规则中的“固定数量”参数设置不合理。整体良好，有少量错误。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 81, comment = '学生能够正确创建结构柱和建筑柱，柱的类型复制操作规范。梁的绘制基本正确，但在沿轴线创建梁时轴线选择错误。梁系统的自动创建完成，但布局规则中的“固定数量”参数设置不合理。整体良好，有少量错误。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123077', 85, '学生能够正确创建基本墙体，墙类型选择正确。幕墙的绘制操作规范，但幕墙网格的全部分段操作中网格间距控制不够精确。幕墙竖挺的创建基本正确，但L形角竖挺未安装。墙饰条的创建完成，但轮廓选择错误。总体良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 85, comment = '学生能够正确创建基本墙体，墙类型选择正确。幕墙的绘制操作规范，但幕墙网格的全部分段操作中网格间距控制不够精确。幕墙竖挺的创建基本正确，但L形角竖挺未安装。墙饰条的创建完成，但轮廓选择错误。总体良好。',
    submit_count = 1, updated_at = now();


-- 张睿 (ID: 6003123082)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123082', 80, '学生对Revit软件界面各组成部分的掌握较好，快速访问工具栏和功能区使用熟练。项目单位和材质设置合理，但全局参数的应用缺乏实例支持。可见性/图形控制基本正确，但在图形显示的详细程度上可进一步优化。总体达到良好水平。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 80, comment = '学生对Revit软件界面各组成部分的掌握较好，快速访问工具栏和功能区使用熟练。项目单位和材质设置合理，但全局参数的应用缺乏实例支持。可见性/图形控制基本正确，但在图形显示的详细程度上可进一步优化。总体达到良好水平。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123082', 81, '实验成果较为完整，能够使用拾取平面方法设置工作平面。模型线的线样式选择合理，但模型文字的深度设置未修改，使用默认值。偏移和镜像命令操作规范，缩放命令使用正确。组的指定位置操作准确，但在编辑组时“删除”图元操作不熟练。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 81, comment = '实验成果较为完整，能够使用拾取平面方法设置工作平面。模型线的线样式选择合理，但模型文字的深度设置未修改，使用默认值。偏移和镜像命令操作规范，缩放命令使用正确。组的指定位置操作准确，但在编辑组时“删除”图元操作不熟练。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123082', 86, '实验成果较为完整，能够独立完成窗标记族的符号线绘制和锁定。族子类别的创建操作规范，但对象样式中的线宽设置不符合出图标准。旋转族的创建正确，但放样融合命令的路径绘制有偏差。族的新建类型操作完成，但未设置所有规格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 86, comment = '实验成果较为完整，能够独立完成窗标记族的符号线绘制和锁定。族子类别的创建操作规范，但对象样式中的线宽设置不符合出图标准。旋转族的创建正确，但放样融合命令的路径绘制有偏差。族的新建类型操作完成，但未设置所有规格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123082', 80, '实验成果较为完整，能够使用放样和放样融合命令创建体量形状。体量模型的透视模式编辑操作正确，但相机位置设置不够理想。分割路径和表面操作完成，但分割间距设置不合理。体量面创建幕墙系统的参数设置基本正确。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 80, comment = '实验成果较为完整，能够使用放样和放样融合命令创建体量形状。体量模型的透视模式编辑操作正确，但相机位置设置不够理想。分割路径和表面操作完成，但分割间距设置不合理。体量面创建幕墙系统的参数设置基本正确。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123082', 85, '实验成果较为完整，能够独立完成标高的绘制和修改。轴网的双标头类型选择正确，附加轴线的创建基本完成，但编号修改时未将“F”改为“1/1”。标高创建中“创建平面视图”选项未勾选，导致部分平面视图缺失。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 85, comment = '实验成果较为完整，能够独立完成标高的绘制和修改。轴网的双标头类型选择正确，附加轴线的创建基本完成，但编号修改时未将“F”改为“1/1”。标高创建中“创建平面视图”选项未勾选，导致部分平面视图缺失。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123082', 84, '实验成果较为完整，能够使用“在轴网上”创建结构柱。梁的放置平面设置正确，但“结构用途”未选择。梁系统的边界编辑操作正确，但梁方向设置错误。柱的高度设置使用“深度”方式但未设置深度值。评定为良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 84, comment = '实验成果较为完整，能够使用“在轴网上”创建结构柱。梁的放置平面设置正确，但“结构用途”未选择。梁系统的边界编辑操作正确，但梁方向设置错误。柱的高度设置使用“深度”方式但未设置深度值。评定为良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123082', 81, '实验成果较为完整，能够使用线工具绘制墙体。幕墙类型选择合理，幕墙网格的添加操作正确，但竖挺的类型选择错误。墙体的高度设置正确，但定位线设置不合理。墙分隔条创建完成但位置偏移。评定为良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 81, comment = '实验成果较为完整，能够使用线工具绘制墙体。幕墙类型选择合理，幕墙网格的添加操作正确，但竖挺的类型选择错误。墙体的高度设置正确，但定位线设置不合理。墙分隔条创建完成但位置偏移。评定为良好。',
    submit_count = 1, updated_at = now();


-- 刘园 (ID: 6003123090)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123090', 81, '实验报告结构清晰，能够按照步骤完成系统设置中的常规、图形、文件位置等选项。项目信息填写规范，但能量设置中的“建筑类型”选择不够准确。ViewCube和导航栏操作熟练，建议在项目浏览器的组织上更加规范。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 81, comment = '实验报告结构清晰，能够按照步骤完成系统设置中的常规、图形、文件位置等选项。项目信息填写规范，但能量设置中的“建筑类型”选择不够准确。ViewCube和导航栏操作熟练，建议在项目浏览器的组织上更加规范。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123090', 83, '学生对工作平面的三种设置方法理解清晰，能够完成南立面外墙的模型线绘制。模型文字的材质设置正确，但深度值输入错误。修剪/延伸和拆分图元命令使用良好，但在镜像命令中未正确设置镜像轴。组的应用基本正确，建议加强练习。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 83, comment = '学生对工作平面的三种设置方法理解清晰，能够完成南立面外墙的模型线绘制。模型文字的材质设置正确，但深度值输入错误。修剪/延伸和拆分图元命令使用良好，但在镜像命令中未正确设置镜像轴。组的应用基本正确，建议加强练习。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123090', 82, '学生对族编辑器的使用熟练度较高，拉伸族创建规范。融合命令中两个轮廓的位置对齐存在偏差，导致融合形状扭曲。窗标记族的平面符号线中圆弧绘制正确，但锁定操作不完整。族的可见性设置基本正确，但详细程度未区分。评定为良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 82, comment = '学生对族编辑器的使用熟练度较高，拉伸族创建规范。融合命令中两个轮廓的位置对齐存在偏差，导致融合形状扭曲。窗标记族的平面符号线中圆弧绘制正确，但锁定操作不完整。族的可见性设置基本正确，但详细程度未区分。评定为良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123090', 85, '学生对体量族编辑器的使用熟练，拉伸和旋转命令应用规范。体量面创建屋顶操作正确，但屋顶厚度和坡度设置错误。体量楼层的生成操作完成，但未检查楼层与体量的对齐。编辑形状轮廓命令使用正确。总体良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 85, comment = '学生对体量族编辑器的使用熟练，拉伸和旋转命令应用规范。体量面创建屋顶操作正确，但屋顶厚度和坡度设置错误。体量楼层的生成操作完成，但未检查楼层与体量的对齐。编辑形状轮廓命令使用正确。总体良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123090', 87, '学生对轴网工具的使用熟练，线工具绘制轴线操作规范。标高的拾取线命令使用正确，但偏移量设置错误。附加轴线的距离控制基本准确，但编号格式不规范。轴线临时尺寸标注调整操作正确，但未调整所有开间。评定为良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 87, comment = '学生对轴网工具的使用熟练，线工具绘制轴线操作规范。标高的拾取线命令使用正确，但偏移量设置错误。附加轴线的距离控制基本准确，但编号格式不规范。轴线临时尺寸标注调整操作正确，但未调整所有开间。评定为良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123090', 84, '学生对结构柱的高度设置理解清晰，能够正确使用“高度”方式。梁系统的创建中支座拾取正确，但次梁生成数量错误。梁的绘制操作规范，但修剪命令使用不当。柱的旋转操作正确。总体良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 84, comment = '学生对结构柱的高度设置理解清晰，能够正确使用“高度”方式。梁系统的创建中支座拾取正确，但次梁生成数量错误。梁的绘制操作规范，但修剪命令使用不当。柱的旋转操作正确。总体良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123090', 83, '学生对墙体的绘制工具使用熟练，能够完成直线和弧线墙体。幕墙的自动网格布置操作正确，但竖挺的创建中“单段网格线”应用错误。墙饰条的路径绘制正确，但未设置偏移量。整体良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 83, comment = '学生对墙体的绘制工具使用熟练，能够完成直线和弧线墙体。幕墙的自动网格布置操作正确，但竖挺的创建中“单段网格线”应用错误。墙饰条的路径绘制正确，但未设置偏移量。整体良好。',
    submit_count = 1, updated_at = now();


-- 李佳怡 (ID: 6003123095)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123095', 82, '学生能够正确区分项目文件和族文件，项目参数设置较为完整。对象样式中的子类别设置基本合理，但在可见性/图形控制中存在个别遗漏，导致某类图元显示异常。整体操作规范，改进后可达到优秀水平。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 82, comment = '学生能够正确区分项目文件和族文件，项目参数设置较为完整。对象样式中的子类别设置基本合理，但在可见性/图形控制中存在个别遗漏，导致某类图元显示异常。整体操作规范，改进后可达到优秀水平。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123095', 85, '实验完成度较高，能够独立完成模型线的绘制和样式选择。模型文字创建操作规范，但工作平面选择时未正确拾取外墙导致文字位置偏移。旋转和阵列命令使用基本正确，但阵列的数量参数设置错误。组编辑中的“属性”选项板应用良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 85, comment = '实验完成度较高，能够独立完成模型线的绘制和样式选择。模型文字创建操作规范，但工作平面选择时未正确拾取外墙导致文字位置偏移。旋转和阵列命令使用基本正确，但阵列的数量参数设置错误。组编辑中的“属性”选项板应用良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123095', 86, '实验完成度较高，能够按照步骤完成窗标记族的创建。族类别和族参数设置正确，符号线绘制规范。旋转族的轴线选择错误但后续修正。放样命令的路径绘制正确，但轮廓选择错误。族参数的实例参数设置合理，但类型参数未设置。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 86, comment = '实验完成度较高，能够按照步骤完成窗标记族的创建。族类别和族参数设置正确，符号线绘制规范。旋转族的轴线选择错误但后续修正。放样命令的路径绘制正确，但轮廓选择错误。族参数的实例参数设置合理，但类型参数未设置。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123095', 85, '实验完成度较高，能够独立完成体量模型的创建和编辑。体量楼层的标高创建规范，但体量楼层对话框中勾选的标高有遗漏。体量面创建墙体时，墙体类型选择不合理。空心形状的切割操作正确，但切割深度不足。评定为良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 85, comment = '实验完成度较高，能够独立完成体量模型的创建和编辑。体量楼层的标高创建规范，但体量楼层对话框中勾选的标高有遗漏。体量面创建墙体时，墙体类型选择不合理。空心形状的切割操作正确，但切割深度不足。评定为良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123095', 84, '实验完成度较高，能够按照步骤完成标高和轴网的创建。标高的复制操作正确，但阵列命令中未选择“移动到”选项。轴网的附加轴线距离设置合理，但手工绘制时起点捕捉不准确。整体良好，有少量错误。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 84, comment = '实验完成度较高，能够按照步骤完成标高和轴网的创建。标高的复制操作正确，但阵列命令中未选择“移动到”选项。轴网的附加轴线距离设置合理，但手工绘制时起点捕捉不准确。整体良好，有少量错误。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123095', 87, '实验完成度较高，能够独立完成结构柱的复制和阵列。梁系统的自动创建完成，但布局规则中“固定间距”参数设置不合理。梁系统的“3D”选项未勾选，导致梁系统为二维。柱的宽度深度参数设置准确。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 87, comment = '实验完成度较高，能够独立完成结构柱的复制和阵列。梁系统的自动创建完成，但布局规则中“固定间距”参数设置不合理。梁系统的“3D”选项未勾选，导致梁系统为二维。柱的宽度深度参数设置准确。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123095', 86, '实验完成度较高，能够独立完成墙体的创建和修改。幕墙网格的“全部分段”操作正确，但未进行局部调整。幕墙竖挺的角竖挺安装位置错误。墙体的复合构造层设置正确，但未修改材质。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 86, comment = '实验完成度较高，能够独立完成墙体的创建和修改。幕墙网格的“全部分段”操作正确，但未进行局部调整。幕墙竖挺的角竖挺安装位置错误。墙体的复合构造层设置正确，但未修改材质。',
    submit_count = 1, updated_at = now();


-- 严瑞哲 (ID: 6003123107)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123107', 85, '学生对“项目”概念理解较深，能够完成项目信息、项目编号等填写。图形设置中的视觉样式选择合理，但在硬件设置中未根据电脑配置优化。过滤器设置基本正确，但对过滤规则的逻辑理解不够深入。总体评价良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 85, comment = '学生对“项目”概念理解较深，能够完成项目信息、项目编号等填写。图形设置中的视觉样式选择合理，但在硬件设置中未根据电脑配置优化。过滤器设置基本正确，但对过滤规则的逻辑理解不够深入。总体评价良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123107', 85, '学生对图元修改命令的掌握较好，对齐和移动命令使用准确。工作平面设置完成，但未显示工作平面。模型线的连续绘制中链选项未勾选，导致绘制中断。组的创建和转换为链接模型操作规范，但附着详图组的创建有困难。评定为良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 85, comment = '学生对图元修改命令的掌握较好，对齐和移动命令使用准确。工作平面设置完成，但未显示工作平面。模型线的连续绘制中链选项未勾选，导致绘制中断。组的创建和转换为链接模型操作规范，但附着详图组的创建有困难。评定为良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123107', 86, '学生对族的基本概念理解清晰，能够正确创建拉伸和融合模型。窗标记族的剖面符号线绘制规范，但未锁定位置。族的测试中修改参数后部分几何图形未正确更新。放样融合命令的路径绘制正确，但两个轮廓的起点未对齐。总体良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 86, comment = '学生对族的基本概念理解清晰，能够正确创建拉伸和融合模型。窗标记族的剖面符号线绘制规范，但未锁定位置。族的测试中修改参数后部分几何图形未正确更新。放样融合命令的路径绘制正确，但两个轮廓的起点未对齐。总体良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123107', 87, '学生对概念体量的基本概念理解清晰，能够正确创建体量模型。体量面创建楼板和幕墙系统的操作规范，但幕墙系统的嵌板材质未设置。分割路径命令应用正确，但分割表面命令未使用。体量模型的连接操作基本正确。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 87, comment = '学生对概念体量的基本概念理解清晰，能够正确创建体量模型。体量面创建楼板和幕墙系统的操作规范，但幕墙系统的嵌板材质未设置。分割路径命令应用正确，但分割表面命令未使用。体量模型的连接操作基本正确。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123107', 87, '学生能够正确创建标高并修改层高。轴网的起始轴线绘制规范，附加轴线的创建使用复制方法。但在轴网标头的对齐和拖拽操作中未调整到位，导致标头重叠。临时尺寸标注调整正确，但部分轴线未锁定。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 87, comment = '学生能够正确创建标高并修改层高。轴网的起始轴线绘制规范，附加轴线的创建使用复制方法。但在轴网标头的对齐和拖拽操作中未调整到位，导致标头重叠。临时尺寸标注调整正确，但部分轴线未锁定。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123107', 82, '学生能够正确创建梁并设置放置平面。结构柱的在柱上放置操作正确，但柱的高度未与标高关联。梁系统的编辑边界操作中，边界线绘制错误。柱的类型复制完成但未修改参数。整体良好，需加强细节。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 82, comment = '学生能够正确创建梁并设置放置平面。结构柱的在柱上放置操作正确，但柱的高度未与标高关联。梁系统的编辑边界操作中，边界线绘制错误。柱的类型复制完成但未修改参数。整体良好，需加强细节。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123107', 81, '学生能够正确创建幕墙并添加网格。竖挺的创建操作规范，但在矩形竖挺的尺寸选择上错误。墙体的修剪和延伸命令使用正确。墙饰条的创建完成但未锁定位置。整体良好，有少量错误。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 81, comment = '学生能够正确创建幕墙并添加网格。竖挺的创建操作规范，但在矩形竖挺的尺寸选择上错误。墙体的修剪和延伸命令使用正确。墙饰条的创建完成但未锁定位置。整体良好，有少量错误。',
    submit_count = 1, updated_at = now();


-- 喻可豪 (ID: 6003123114)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123114', 83, '实验完成度较高，能够独立完成绘图环境系统设置中的大部分选项。项目单位和材质设置合理，但“检查拼写”和“宏”设置操作不熟练。视图样板保存操作正确，但未设置详细程度。综合评定为良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 83, comment = '实验完成度较高，能够独立完成绘图环境系统设置中的大部分选项。项目单位和材质设置合理，但“检查拼写”和“宏”设置操作不熟练。视图样板保存操作正确，但未设置详细程度。综合评定为良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123114', 87, '实验报告结构清晰，能够按步骤完成模型线和模型文字的创建。偏移和修剪命令使用规范，在镜像命令中能够正确复制图元。组的阵列应用正确，但在组的原点标高偏移参数设置上理解不够。整体良好，有提升空间。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 87, comment = '实验报告结构清晰，能够按步骤完成模型线和模型文字的创建。偏移和修剪命令使用规范，在镜像命令中能够正确复制图元。组的阵列应用正确，但在组的原点标高偏移参数设置上理解不够。整体良好，有提升空间。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123114', 82, '实验报告逻辑清晰，能够按步骤完成族创建。窗标记族的符号线可见性设置基本正确，但未设置“精细/中等/粗略”不同级别。拉伸命令使用正确，融合命令的轮廓绘制出现重复线。族的类型创建完成，但参数值输入错误。建议加强练习。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 82, comment = '实验报告逻辑清晰，能够按步骤完成族创建。窗标记族的符号线可见性设置基本正确，但未设置“精细/中等/粗略”不同级别。拉伸命令使用正确，融合命令的轮廓绘制出现重复线。族的类型创建完成，但参数值输入错误。建议加强练习。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123114', 82, '实验报告逻辑清晰，能够按步骤完成体量模型的创建。体量模型的表面创建操作正确，但放样融合命令的路径绘制有偏差。体量楼层的自动更新设置正确，但体量模型参数化调整后未验证楼层更新。整体良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 82, comment = '实验报告逻辑清晰，能够按步骤完成体量模型的创建。体量模型的表面创建操作正确，但放样融合命令的路径绘制有偏差。体量楼层的自动更新设置正确，但体量模型参数化调整后未验证楼层更新。整体良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123114', 83, '实验报告逻辑清晰，能够按步骤完成标高和轴网的各项操作。标高的阵列创建完成，但阵列命令中的“分组”选项设置错误。轴网的镜像操作正确，但附加轴线的编号修改未完成。整体良好，需加强细节控制。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 83, comment = '实验报告逻辑清晰，能够按步骤完成标高和轴网的各项操作。标高的阵列创建完成，但阵列命令中的“分组”选项设置错误。轴网的镜像操作正确，但附加轴线的编号修改未完成。整体良好，需加强细节控制。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123114', 83, '实验报告逻辑清晰，能够按步骤完成结构构件的创建。结构柱的镜像操作正确。梁系统的创建中“自动创建梁系统”工具使用正确，但支座拾取不完整。梁的绘制中“结构用途”设置正确。评定为良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 83, comment = '实验报告逻辑清晰，能够按步骤完成结构构件的创建。结构柱的镜像操作正确。梁系统的创建中“自动创建梁系统”工具使用正确，但支座拾取不完整。梁的绘制中“结构用途”设置正确。评定为良好。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123114', 85, '实验报告逻辑清晰，能够按步骤完成墙体和幕墙的创建。幕墙的类型选择正确，幕墙网格的添加操作完成但存在重复网格。墙体的高度设置正确，但定位线选择“核心面”而非“面层面”。墙饰条的轮廓设置合理。评定为良好。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 85, comment = '实验报告逻辑清晰，能够按步骤完成墙体和幕墙的创建。幕墙的类型选择正确，幕墙网格的添加操作完成但存在重复网格。墙体的高度设置正确，但定位线选择“核心面”而非“面层面”。墙饰条的轮廓设置合理。评定为良好。',
    submit_count = 1, updated_at = now();


-- 刘翔 (ID: 6003123121)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123121', 71, '学生能够基本完成项目信息和常规设置，但对Revit的BIM工作机制理解较为浅显。图元属性概念模糊，操作中出现多次返工。图形显示设置基本正确，但未设置可见性/图形中的过滤器。项目浏览器存在命名混乱。需加强基础理论学习。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 71, comment = '学生能够基本完成项目信息和常规设置，但对Revit的BIM工作机制理解较为浅显。图元属性概念模糊，操作中出现多次返工。图形显示设置基本正确，但未设置可见性/图形中的过滤器。项目浏览器存在命名混乱。需加强基础理论学习。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123121', 77, '学生能够基本完成工作平面设置，但未能理解三种设置方法的适用场景。模型线绘制完成，但线样式未选择，使用默认样式。模型文字创建成功，但深度和材质均未设置。对齐和移动命令操作正确，但旋转命令的角度控制不精确。总体表现一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 77, comment = '学生能够基本完成工作平面设置，但未能理解三种设置方法的适用场景。模型线绘制完成，但线样式未选择，使用默认样式。模型文字创建成功，但深度和材质均未设置。对齐和移动命令操作正确，但旋转命令的角度控制不精确。总体表现一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123121', 72, '学生能够完成族样板的选择和族类别的设置，但对族参数的意义理解不深。窗标记族的符号线绘制基本完成，但圆弧方向错误。拉伸命令使用正确，但拉伸终点设置过大。旋转命令的轴线未正确放置。族的可见性设置未做，导致族载入后显示不全。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 72, comment = '学生能够完成族样板的选择和族类别的设置，但对族参数的意义理解不深。窗标记族的符号线绘制基本完成，但圆弧方向错误。拉伸命令使用正确，但拉伸终点设置过大。旋转命令的轴线未正确放置。族的可见性设置未做，导致族载入后显示不全。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123121', 75, '学生能够完成内建体量的创建，但体量模型的形状简单，仅使用了拉伸命令。体量面创建墙和楼板操作正确，但未创建幕墙系统。体量楼层的标高设置存在错误，导致楼层切割位置不对。空心形状未创建。总体表现一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 75, comment = '学生能够完成内建体量的创建，但体量模型的形状简单，仅使用了拉伸命令。体量面创建墙和楼板操作正确，但未创建幕墙系统。体量楼层的标高设置存在错误，导致楼层切割位置不对。空心形状未创建。总体表现一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123121', 71, '学生能够完成标高的绘制，但标高类型选择错误，使用了单标头类型。轴网创建基本完成，但轴线之间的间距控制不准确，未使用临时尺寸标注调整。附加轴线创建完成但编号未修改。总体表现一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 71, comment = '学生能够完成标高的绘制，但标高类型选择错误，使用了单标头类型。轴网创建基本完成，但轴线之间的间距控制不准确，未使用临时尺寸标注调整。附加轴线创建完成但编号未修改。总体表现一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123121', 77, '学生能够创建结构柱，但未新建300×300mm类型，使用默认类型。梁的绘制完成，但未设置结构用途。梁系统的创建中支座拾取错误，导致次梁位置不对。柱的放置方法单一，仅使用了单击放置。总体表现一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 77, comment = '学生能够创建结构柱，但未新建300×300mm类型，使用默认类型。梁的绘制完成，但未设置结构用途。梁系统的创建中支座拾取错误，导致次梁位置不对。柱的放置方法单一，仅使用了单击放置。总体表现一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123121', 71, '学生能够创建基本墙体，但墙类型选择错误，使用了基本墙而非复合墙。幕墙的绘制操作正确，但未添加网格和竖挺。墙体的高度设置正确，但定位线未设置。墙饰条和分隔条未创建。总体表现一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 71, comment = '学生能够创建基本墙体，但墙类型选择错误，使用了基本墙而非复合墙。幕墙的绘制操作正确，但未添加网格和竖挺。墙体的高度设置正确，但定位线未设置。墙饰条和分隔条未创建。总体表现一般。',
    submit_count = 1, updated_at = now();


-- 毕子健 (ID: 6003123133)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123133', 73, '实验成果基本符合要求，能够完成软件界面各组件的识别和基本操作。系统设置中的“常规”和“图形”选项卡设置正确，但“文件位置”和“渲染”设置存在错误。项目信息填写不完整，材质设置使用默认值未作修改。整体表现一般，有待提高。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 73, comment = '实验成果基本符合要求，能够完成软件界面各组件的识别和基本操作。系统设置中的“常规”和“图形”选项卡设置正确，但“文件位置”和“渲染”设置存在错误。项目信息填写不完整，材质设置使用默认值未作修改。整体表现一般，有待提高。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123133', 77, '实验成果基本符合要求，能够使用“拾取一个平面”方法设置工作平面。模型线的单段线绘制正确，但连续绘制功能未使用。模型文字放置位置偏差较大。偏移和镜像命令操作存在错误，阵列命令未完成。组的创建操作基本正确，但未编辑组。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 77, comment = '实验成果基本符合要求，能够使用“拾取一个平面”方法设置工作平面。模型线的单段线绘制正确，但连续绘制功能未使用。模型文字放置位置偏差较大。偏移和镜像命令操作存在错误，阵列命令未完成。组的创建操作基本正确，但未编辑组。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123133', 71, '实验成果基本符合要求，能够创建窗标记族但符号线未锁定。族子类别创建完成但对象样式未修改。融合命令中使用矩形和圆形轮廓，但未设置融合起点和终点。放样命令的路径绘制正确，但轮廓未闭合。族的新建类型操作完成但未保存。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 71, comment = '实验成果基本符合要求，能够创建窗标记族但符号线未锁定。族子类别创建完成但对象样式未修改。融合命令中使用矩形和圆形轮廓，但未设置融合起点和终点。放样命令的路径绘制正确，但轮廓未闭合。族的新建类型操作完成但未保存。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123133', 71, '实验成果基本符合要求，能够创建体量模型并使用旋转命令。体量面创建屋顶操作完成，但屋顶与体量面不完全贴合。分割路径命令使用错误，导致分割不均匀。透视模式中未调整视图裁剪框。体量楼层生成不完整。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 71, comment = '实验成果基本符合要求，能够创建体量模型并使用旋转命令。体量面创建屋顶操作完成，但屋顶与体量面不完全贴合。分割路径命令使用错误，导致分割不均匀。透视模式中未调整视图裁剪框。体量楼层生成不完整。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123133', 76, '实验成果基本符合要求，能够使用标高工具创建新标高。轴网的线工具绘制正确，但双标头类型未选择。附加轴线距离设置正确但编号错误。阵列创建标高操作为做，仅使用了复制方法。标高修改操作正确。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 76, comment = '实验成果基本符合要求，能够使用标高工具创建新标高。轴网的线工具绘制正确，但双标头类型未选择。附加轴线距离设置正确但编号错误。阵列创建标高操作为做，仅使用了复制方法。标高修改操作正确。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123133', 76, '实验成果基本符合要求，能够创建建筑柱并复制新类型。梁的沿轴线创建操作正确但轴线选择错误。梁系统的边界编辑操作中未修改边界。柱的旋转操作未做。梁系统创建完成但布局规则参数错误。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 76, comment = '实验成果基本符合要求，能够创建建筑柱并复制新类型。梁的沿轴线创建操作正确但轴线选择错误。梁系统的边界编辑操作中未修改边界。柱的旋转操作未做。梁系统创建完成但布局规则参数错误。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123133', 76, '实验成果基本符合要求，能够完成直线墙体的绘制。幕墙创建完成，但网格添加操作中“全部分段”命令使用错误。幕墙竖挺未创建。墙体的修改命令使用正确但效率低。墙饰条未创建。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 76, comment = '实验成果基本符合要求，能够完成直线墙体的绘制。幕墙创建完成，但网格添加操作中“全部分段”命令使用错误。幕墙竖挺未创建。墙体的修改命令使用正确但效率低。墙饰条未创建。',
    submit_count = 1, updated_at = now();


-- 张宇涵 (ID: 6003123161)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123161', 71, '学生对ViewCube和导航栏的使用较为熟练，但项目浏览器和属性选项板的操作不够规范。项目参数设置存在遗漏，对象样式中的线宽设置随意。可见性/图形控制逻辑混乱，导致视图显示异常。建议按照指导书重新练习。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 71, comment = '学生对ViewCube和导航栏的使用较为熟练，但项目浏览器和属性选项板的操作不够规范。项目参数设置存在遗漏，对象样式中的线宽设置随意。可见性/图形控制逻辑混乱，导致视图显示异常。建议按照指导书重新练习。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123161', 72, '学生对工作平面查看器的使用不够熟练，未能正确显示工作平面。模型线的绘制工具选择错误，使用了圆形工具而非线工具。模型文字的创建基本正确，但深度参数设置过大。修剪/延伸命令操作不当，导致图元被错误修剪。组的应用仅完成了创建，未练习编辑。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 72, comment = '学生对工作平面查看器的使用不够熟练，未能正确显示工作平面。模型线的绘制工具选择错误，使用了圆形工具而非线工具。模型文字的创建基本正确，但深度参数设置过大。修剪/延伸命令操作不当，导致图元被错误修剪。组的应用仅完成了创建，未练习编辑。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123161', 72, '学生对族编辑器的操作不够熟练，拉伸轮廓绘制反复修改。窗标记族的平面符号线中矩形绘制正确，但圆弧未绘制。族的测试中修改参数导致族几何图形错误。放样融合命令未完成。族的文件保存路径错误，但基本完成了部分任务。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 72, comment = '学生对族编辑器的操作不够熟练，拉伸轮廓绘制反复修改。窗标记族的平面符号线中矩形绘制正确，但圆弧未绘制。族的测试中修改参数导致族几何图形错误。放样融合命令未完成。族的文件保存路径错误，但基本完成了部分任务。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123161', 72, '学生对体量族的基本操作不够熟练，融合命令中两个轮廓的对齐错误。体量面创建墙体时，拾取面操作多次失败。体量楼层的创建未完成。编辑形状轮廓命令使用正确但操作繁琐。实验报告内容简略。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 72, comment = '学生对体量族的基本操作不够熟练，融合命令中两个轮廓的对齐错误。体量面创建墙体时，拾取面操作多次失败。体量楼层的创建未完成。编辑形状轮廓命令使用正确但操作繁琐。实验报告内容简略。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123161', 73, '学生对标高和轴网的操作不够熟练，绘制标高时偏移量设置错误导致标高位置错误。轴网绘制中轴线起点和终点捕捉不准确，导致轴线倾斜。附加轴线的创建使用手工绘制但位置偏差较大。临时尺寸标注未使用。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 73, comment = '学生对标高和轴网的操作不够熟练，绘制标高时偏移量设置错误导致标高位置错误。轴网绘制中轴线起点和终点捕捉不准确，导致轴线倾斜。附加轴线的创建使用手工绘制但位置偏差较大。临时尺寸标注未使用。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123161', 73, '学生对结构柱和建筑柱的区别理解不清，创建了建筑柱但标注为结构柱。梁的绘制操作正确，但未设置放置平面。梁系统的自动创建未完成。柱的阵列操作错误。实验报告内容简略。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 73, comment = '学生对结构柱和建筑柱的区别理解不清，创建了建筑柱但标注为结构柱。梁的绘制操作正确，但未设置放置平面。梁系统的自动创建未完成。柱的阵列操作错误。实验报告内容简略。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123161', 73, '学生对墙体的绘制工具不够熟练，矩形房间墙体绘制中出现缺口。幕墙的类型选择错误，使用了常规墙代替。幕墙网格未添加。墙饰条创建但轮廓未设置。实验报告内容简略。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 73, comment = '学生对墙体的绘制工具不够熟练，矩形房间墙体绘制中出现缺口。幕墙的类型选择错误，使用了常规墙代替。幕墙网格未添加。墙饰条创建但轮廓未设置。实验报告内容简略。',
    submit_count = 1, updated_at = now();


-- 王燕 (ID: 6003123176)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123176', 76, '能够按照步骤完成项目信息的部分填写，但对“能量设置”参数理解错误。系统设置中的硬件和宏设置未做任何调整，保持默认。图形显示设置基本正确，但未设置视图样板。实验成果存在较多瑕疵，评定为一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 76, comment = '能够按照步骤完成项目信息的部分填写，但对“能量设置”参数理解错误。系统设置中的硬件和宏设置未做任何调整，保持默认。图形显示设置基本正确，但未设置视图样板。实验成果存在较多瑕疵，评定为一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123176', 77, '实验完成度中等，能够设置工作平面但未切换到正确视图。模型线的样式选择为细线，与要求不符。模型文字的可视性设置正确，但材质未选择。拆分图元命令使用正确，但缩放命令的应用存在参数错误。组的指定位置操作有误。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 77, comment = '实验完成度中等，能够设置工作平面但未切换到正确视图。模型线的样式选择为细线，与要求不符。模型文字的可视性设置正确，但材质未选择。拆分图元命令使用正确，但缩放命令的应用存在参数错误。组的指定位置操作有误。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123176', 76, '实验完成度中等，能够完成窗标记族的族类别设置。符号线的线和弧线绘制基本正确，但未使用“符号线”工具而使用了“模型线”。拉伸命令使用正确，但融合命令未设置轮廓的高度参数。族的可见性设置中仅勾选了平面视图。总体一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 76, comment = '实验完成度中等，能够完成窗标记族的族类别设置。符号线的线和弧线绘制基本正确，但未使用“符号线”工具而使用了“模型线”。拉伸命令使用正确，但融合命令未设置轮廓的高度参数。族的可见性设置中仅勾选了平面视图。总体一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123176', 73, '实验完成度中等，能够完成内建体量的命名和进入编辑器。拉伸命令创建体量正确，但未创建其他形状。体量面创建楼板操作正确，但未创建墙和屋顶。空心形状创建但未进行切割操作。体量楼层未生成。总体一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 73, comment = '实验完成度中等，能够完成内建体量的命名和进入编辑器。拉伸命令创建体量正确，但未创建其他形状。体量面创建楼板操作正确，但未创建墙和屋顶。空心形状创建但未进行切割操作。体量楼层未生成。总体一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123176', 76, '实验完成度中等，能够完成标高的创建但未修改层高。轴网的起始轴线绘制正确，但第二根轴线未使用对齐虚线。附加轴线创建未完成。标高和轴网的修改操作基本正确但效率低。总体一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 76, comment = '实验完成度中等，能够完成标高的创建但未修改层高。轴网的起始轴线绘制正确，但第二根轴线未使用对齐虚线。附加轴线创建未完成。标高和轴网的修改操作基本正确但效率低。总体一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123176', 72, '实验完成度中等，能够创建结构柱并使用“在轴网上”放置。梁的绘制操作基本正确，但梁类型选择错误。梁系统的创建中未使用“自动创建梁系统”工具，而是手动绘制了次梁。柱的镜像操作正确。总体一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 72, comment = '实验完成度中等，能够创建结构柱并使用“在轴网上”放置。梁的绘制操作基本正确，但梁类型选择错误。梁系统的创建中未使用“自动创建梁系统”工具，而是手动绘制了次梁。柱的镜像操作正确。总体一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123176', 76, '实验完成度中等，能够完成墙体的创建和基本修改。幕墙的绘制操作正确，但未选择正确的幕墙类型。幕墙竖挺的创建操作错误。墙分隔条创建完成但位置不正确。墙体高度设置正确。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 76, comment = '实验完成度中等，能够完成墙体的创建和基本修改。幕墙的绘制操作正确，但未选择正确的幕墙类型。幕墙竖挺的创建操作错误。墙分隔条创建完成但位置不正确。墙体高度设置正确。',
    submit_count = 1, updated_at = now();


-- 曾照羿 (ID: 6003123177)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123177', 70, '学生完成度中等，能够创建项目文件并设置项目单位。但对图元属性的分类理解不清，对象样式未创建子类别。过滤器设置未完成。界面操作熟练度不足，建议加强课后练习，巩固基本概念。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 70, comment = '学生完成度中等，能够创建项目文件并设置项目单位。但对图元属性的分类理解不清，对象样式未创建子类别。过滤器设置未完成。界面操作熟练度不足，建议加强课后练习，巩固基本概念。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123177', 75, '学生能够完成工作平面的编辑和切换，但操作过程中多次重复。模型线绘制中使用拾取线工具而非手动绘制。模型文字创建成功但未设置深度。对齐和移动命令使用正确，但偏移命令的方向控制错误。组的编辑中“添加”图元操作不熟练，总体一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 75, comment = '学生能够完成工作平面的编辑和切换，但操作过程中多次重复。模型线绘制中使用拾取线工具而非手动绘制。模型文字创建成功但未设置深度。对齐和移动命令使用正确，但偏移命令的方向控制错误。组的编辑中“添加”图元操作不熟练，总体一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123177', 71, '学生能够创建族文件，但窗标记族的符号线绘制不规范，存在重叠。族子类别未创建。旋转族的创建中轴线选择错误导致形状错误。放样命令的路径和轮廓均存在问题。族的类型新建操作中参数值输入随意。实验报告内容简略。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 71, comment = '学生能够创建族文件，但窗标记族的符号线绘制不规范，存在重叠。族子类别未创建。旋转族的创建中轴线选择错误导致形状错误。放样命令的路径和轮廓均存在问题。族的类型新建操作中参数值输入随意。实验报告内容简略。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123177', 75, '学生能够创建体量模型，但体量面创建建筑构件时参数选择随意。放样命令的路径绘制错误导致体量形状扭曲。体量模型的可见性设置未做，导致体量在视图中不显示。体量楼层的标高创建完成但未应用。评定为一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 75, comment = '学生能够创建体量模型，但体量面创建建筑构件时参数选择随意。放样命令的路径绘制错误导致体量形状扭曲。体量模型的可见性设置未做，导致体量在视图中不显示。体量楼层的标高创建完成但未应用。评定为一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123177', 70, '学生能够创建标高，但未勾选“创建平面视图”。轴网绘制中轴线标头位置未调整，导致标头重叠。附加轴线编号修改错误。临时尺寸标注调整不精确。实验报告内容较简略，评定为一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 70, comment = '学生能够创建标高，但未勾选“创建平面视图”。轴网绘制中轴线标头位置未调整，导致标头重叠。附加轴线编号修改错误。临时尺寸标注调整不精确。实验报告内容较简略，评定为一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123177', 75, '学生能够创建梁系统，但布局规则中的“固定数量”参数未设置，使用默认值。结构柱的高度设置错误，导致柱悬空。梁的绘制中“三维捕捉”未勾选。柱的复制操作正确。评定为一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 75, comment = '学生能够创建梁系统，但布局规则中的“固定数量”参数未设置，使用默认值。结构柱的高度设置错误，导致柱悬空。梁的绘制中“三维捕捉”未勾选。柱的复制操作正确。评定为一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123177', 76, '学生能够创建墙体，但未使用复合墙类型。幕墙的绘制操作基本正确，但网格添加操作未完成。墙饰条的创建使用默认轮廓，深度未设置。墙体的修剪命令使用正确。整体一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 76, comment = '学生能够创建墙体，但未使用复合墙类型。幕墙的绘制操作基本正确，但网格添加操作未完成。墙饰条的创建使用默认轮廓，深度未设置。墙体的修剪命令使用正确。整体一般。',
    submit_count = 1, updated_at = now();


-- 陈慧骏 (ID: 6003123180)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123180', 77, '实验报告内容较简略，缺少关键步骤截图。系统设置中的“用户界面”设置未按指导书要求完成。项目信息中的地址和状态填写错误。可见性/图形控制仅完成了模型类别设置，注释和导入类别未设置。整体表现一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 77, comment = '实验报告内容较简略，缺少关键步骤截图。系统设置中的“用户界面”设置未按指导书要求完成。项目信息中的地址和状态填写错误。可见性/图形控制仅完成了模型类别设置，注释和导入类别未设置。整体表现一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123180', 77, '实验报告内容较简略，缺少关键操作截图。工作平面设置完成，但未使用工作平面查看器验证。模型线的连续绘制未勾选链选项。模型文字的放置位置偏离指定区域。阵列命令中的角度控制错误。组的转换操作未完成。评定为一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 77, comment = '实验报告内容较简略，缺少关键操作截图。工作平面设置完成，但未使用工作平面查看器验证。模型线的连续绘制未勾选链选项。模型文字的放置位置偏离指定区域。阵列命令中的角度控制错误。组的转换操作未完成。评定为一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123180', 76, '实验成果存在较多瑕疵。窗标记族的平面符号线未锁定，剖面符号线未绘制。拉伸命令的轮廓未闭合导致拉伸失败。融合命令的两个轮廓绘制在不同工作平面。族参数添加后未给几何图形指定参数。整体表现一般，需加强基础训练。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 76, comment = '实验成果存在较多瑕疵。窗标记族的平面符号线未锁定，剖面符号线未绘制。拉伸命令的轮廓未闭合导致拉伸失败。融合命令的两个轮廓绘制在不同工作平面。族参数添加后未给几何图形指定参数。整体表现一般，需加强基础训练。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123180', 71, '实验成果存在较多瑕疵。体量模型的表面创建操作错误，使用了模型线代替。体量面创建幕墙系统时网格添加失败。分割路径命令未使用。透视模式中未设置视觉样式。整体表现一般，需加强练习。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 71, comment = '实验成果存在较多瑕疵。体量模型的表面创建操作错误，使用了模型线代替。体量面创建幕墙系统时网格添加失败。分割路径命令未使用。透视模式中未设置视觉样式。整体表现一般，需加强练习。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123180', 73, '实验成果存在较多瑕疵。标高创建中使用拾取线命令但未设置偏移量。轴网的复制操作正确，但镜像操作错误。附加轴线距离控制不准确。标高修改完成但未验证平面视图的对应关系。整体表现一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 73, comment = '实验成果存在较多瑕疵。标高创建中使用拾取线命令但未设置偏移量。轴网的复制操作正确，但镜像操作错误。附加轴线距离控制不准确。标高修改完成但未验证平面视图的对应关系。整体表现一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123180', 72, '实验成果存在较多瑕疵。结构柱的类型复制完成后未修改参数。梁系统的边界编辑中未设置梁方向。梁的绘制操作不规范，未使用选项栏设置。柱的放置后旋转功能使用错误。整体表现一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 72, comment = '实验成果存在较多瑕疵。结构柱的类型复制完成后未修改参数。梁系统的边界编辑中未设置梁方向。梁的绘制操作不规范，未使用选项栏设置。柱的放置后旋转功能使用错误。整体表现一般。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123180', 72, '实验成果存在较多瑕疵。墙体的定位线设置错误导致墙体偏移。幕墙网格的添加操作中线段选择错误。幕墙竖挺的“单段网格线”应用中未正确对齐。墙饰条的路径绘制不完整。评定为一般。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 72, comment = '实验成果存在较多瑕疵。墙体的定位线设置错误导致墙体偏移。幕墙网格的添加操作中线段选择错误。幕墙竖挺的“单段网格线”应用中未正确对齐。墙饰条的路径绘制不完整。评定为一般。',
    submit_count = 1, updated_at = now();


-- 邓志明 (ID: 6003123182)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123182', 65, '学生能够基本完成项目文件的创建和项目信息的部分填写，但项目参数和全局参数未设置。系统设置中的“图形”和“常规”选项卡设置正确，但“渲染”和“SteeringWheels”设置未做。图元属性概念基本正确，但操作中多次求助。达到合格标准。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 65, comment = '学生能够基本完成项目文件的创建和项目信息的部分填写，但项目参数和全局参数未设置。系统设置中的“图形”和“常规”选项卡设置正确，但“渲染”和“SteeringWheels”设置未做。图元属性概念基本正确，但操作中多次求助。达到合格标准。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123182', 65, '学生能够基本完成工作平面的设置，但未理解其意义。模型线绘制完成，但存在断线情况。模型文字创建成功，但深度和材质均使用默认值。对齐和移动命令操作正确，但旋转命令未练习。组的创建基本完成，但未进行任何编辑。达到合格标准。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 65, comment = '学生能够基本完成工作平面的设置，但未理解其意义。模型线绘制完成，但存在断线情况。模型文字创建成功，但深度和材质均使用默认值。对齐和移动命令操作正确，但旋转命令未练习。组的创建基本完成，但未进行任何编辑。达到合格标准。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123182', 64, '学生能够完成族样板的选择和族文件的创建。窗标记族的符号线部分绘制，但圆弧和直线未连接。拉伸命令完成了一个简单立方体。族的测试和新建类型未做。实验成果勉强达到合格线，能够体现对族的基本理解。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 64, comment = '学生能够完成族样板的选择和族文件的创建。窗标记族的符号线部分绘制，但圆弧和直线未连接。拉伸命令完成了一个简单立方体。族的测试和新建类型未做。实验成果勉强达到合格线，能够体现对族的基本理解。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123182', 63, '学生能够完成内建体量的创建和命名。体量模型仅创建了简单的拉伸立方体。体量面创建墙的操作正确，但未创建楼板、屋顶和幕墙系统。体量楼层未创建。实验成果勉强达到合格标准。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 63, comment = '学生能够完成内建体量的创建和命名。体量模型仅创建了简单的拉伸立方体。体量面创建墙的操作正确，但未创建楼板、屋顶和幕墙系统。体量楼层未创建。实验成果勉强达到合格标准。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123182', 66, '学生能够完成标高的创建，但标高类型和偏移量均使用默认值。轴网的起始轴线绘制正确，但未绘制第二根轴线。附加轴线未创建。标高修改操作完成。实验成果勉强达到合格标准。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 66, comment = '学生能够完成标高的创建，但标高类型和偏移量均使用默认值。轴网的起始轴线绘制正确，但未绘制第二根轴线。附加轴线未创建。标高修改操作完成。实验成果勉强达到合格标准。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123182', 65, '学生能够创建结构柱，但未新建类型，使用默认柱尺寸。梁的绘制完成一根。梁系统未创建。柱的高度设置正确。实验成果勉强达到合格标准。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 65, comment = '学生能够创建结构柱，但未新建类型，使用默认柱尺寸。梁的绘制完成一根。梁系统未创建。柱的高度设置正确。实验成果勉强达到合格标准。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123182', 66, '学生能够创建基本墙体，使用默认墙类型。幕墙的绘制操作正确，但未添加网格和竖挺。墙饰条和分隔条未创建。墙体高度设置正确。实验成果勉强达到合格标准。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 66, comment = '学生能够创建基本墙体，使用默认墙类型。幕墙的绘制操作正确，但未添加网格和竖挺。墙饰条和分隔条未创建。墙体高度设置正确。实验成果勉强达到合格标准。',
    submit_count = 1, updated_at = now();


-- 李启进 (ID: 6003123185)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123185', 63, '实验成果勉强符合最低要求。能够打开软件界面并识别主要组件，但系统设置中多项未完成。项目单位设置正确，但材质未设置。可见性/图形控制仅完成了墙体类的隐藏，其他类别未处理。需在后续实验中加强投入。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 63, comment = '实验成果勉强符合最低要求。能够打开软件界面并识别主要组件，但系统设置中多项未完成。项目单位设置正确，但材质未设置。可见性/图形控制仅完成了墙体类的隐藏，其他类别未处理。需在后续实验中加强投入。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123185', 67, '实验成果勉强符合要求。工作平面设置正确，但未显示工作平面。模型线绘制中样式选择错误。模型文字材质未设置。偏移和镜像命令操作有误，但移动命令正确。组的指定位置操作正确，但未转换为链接模型。整体表现合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 67, comment = '实验成果勉强符合要求。工作平面设置正确，但未显示工作平面。模型线绘制中样式选择错误。模型文字材质未设置。偏移和镜像命令操作有误，但移动命令正确。组的指定位置操作正确，但未转换为链接模型。整体表现合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123185', 64, '实验成果基本符合最低要求。能够完成窗标记族的族类别和族参数设置，但符号线绘制缺失。拉伸命令使用正确，但未设置材质。融合命令未完成。族的保存操作正确。整体表现合格，但需大幅改进。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 64, comment = '实验成果基本符合最低要求。能够完成窗标记族的族类别和族参数设置，但符号线绘制缺失。拉伸命令使用正确，但未设置材质。融合命令未完成。族的保存操作正确。整体表现合格，但需大幅改进。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123185', 67, '实验成果基本符合最低要求。能够进入概念体量编辑器，完成拉伸体量的创建。体量面创建楼板操作正确但位置偏移。空心形状创建但未完成切割。体量楼层未生成。整体合格，但内容不完整。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 67, comment = '实验成果基本符合最低要求。能够进入概念体量编辑器，完成拉伸体量的创建。体量面创建楼板操作正确但位置偏移。空心形状创建但未完成切割。体量楼层未生成。整体合格，但内容不完整。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123185', 65, '实验成果基本符合最低要求。能够使用标高工具绘制一根标高。轴网的线工具绘制了一根轴线。未完成完整轴网系统。标高和轴网的修改操作基本正确。整体合格，但内容不完整。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 65, comment = '实验成果基本符合最低要求。能够使用标高工具绘制一根标高。轴网的线工具绘制了一根轴线。未完成完整轴网系统。标高和轴网的修改操作基本正确。整体合格，但内容不完整。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123185', 64, '实验成果基本符合最低要求。能够创建建筑柱。梁的沿轴线创建操作正确但未完成所有轴线。梁系统未创建。柱的复制操作完成。整体合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 64, comment = '实验成果基本符合最低要求。能够创建建筑柱。梁的沿轴线创建操作正确但未完成所有轴线。梁系统未创建。柱的复制操作完成。整体合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123185', 60, '实验成果基本符合最低要求。能够完成直线墙体的绘制。幕墙创建完成但未进行任何细分。墙体修改命令操作正确。墙饰条未创建。整体合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 60, comment = '实验成果基本符合最低要求。能够完成直线墙体的绘制。幕墙创建完成但未进行任何细分。墙体修改命令操作正确。墙饰条未创建。整体合格。',
    submit_count = 1, updated_at = now();


-- 程明坤 (ID: 6003123186)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123186', 62, '学生对Revit的基本概念有初步了解，能够完成项目信息中的项目名称和编号填写。但对象样式和过滤器设置完全未做。图形显示设置基本正确，但未设置视图样板。实验报告不完整，勉强合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 62, comment = '学生对Revit的基本概念有初步了解，能够完成项目信息中的项目名称和编号填写。但对象样式和过滤器设置完全未做。图形显示设置基本正确，但未设置视图样板。实验报告不完整，勉强合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123186', 67, '学生对工作平面的理解较浅，但能够按照步骤完成设置。模型线的单段线绘制正确，连续绘制未完成。模型文字深度设置正确，但材质错误。修剪/延伸命令使用基本正确，但拆分图元命令未操作。组的创建和编辑仅完成了第一步骤。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 67, comment = '学生对工作平面的理解较浅，但能够按照步骤完成设置。模型线的单段线绘制正确，连续绘制未完成。模型文字深度设置正确，但材质错误。修剪/延伸命令使用基本正确，但拆分图元命令未操作。组的创建和编辑仅完成了第一步骤。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123186', 60, '学生能够创建族文件并选择公制窗样板。窗标记族的符号线未绘制，直接跳过了该步骤。拉伸命令完成，但拉伸起点和终点均为0导致无实体。族的可见性设置未做。提交了族文件但内容不完整，勉强合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 60, comment = '学生能够创建族文件并选择公制窗样板。窗标记族的符号线未绘制，直接跳过了该步骤。拉伸命令完成，但拉伸起点和终点均为0导致无实体。族的可见性设置未做。提交了族文件但内容不完整，勉强合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123186', 67, '学生能够创建体量文件，但体量模型的形状不符合设计要求。体量面创建墙体时拾取面错误导致墙体位置不对。分割路径和表面未操作。体量楼层的标高创建完成但未生成立面。评定为合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 67, comment = '学生能够创建体量文件，但体量模型的形状不符合设计要求。体量面创建墙体时拾取面错误导致墙体位置不对。分割路径和表面未操作。体量楼层的标高创建完成但未生成立面。评定为合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123186', 67, '学生能够创建标高但未修改层高。轴网创建中仅绘制了起始轴线。附加轴线未创建。临时尺寸标注未使用。实验报告内容缺失较多，但提交了部分成果，勉强合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 67, comment = '学生能够创建标高但未修改层高。轴网创建中仅绘制了起始轴线。附加轴线未创建。临时尺寸标注未使用。实验报告内容缺失较多，但提交了部分成果，勉强合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123186', 64, '学生能够创建结构柱并使用“在轴网上”放置了部分柱子。梁的绘制操作正确但未设置结构用途。梁系统未涉及。柱的高度设置使用“高度”方式但标高选择错误。评定为合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 64, comment = '学生能够创建结构柱并使用“在轴网上”放置了部分柱子。梁的绘制操作正确但未设置结构用途。梁系统未涉及。柱的高度设置使用“高度”方式但标高选择错误。评定为合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123186', 66, '学生能够创建墙体，但未设置高度，使用默认值。幕墙的绘制操作正确但类型选择错误。幕墙网格和竖挺未创建。墙饰条未创建。评定为合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 66, comment = '学生能够创建墙体，但未设置高度，使用默认值。幕墙的绘制操作正确但类型选择错误。幕墙网格和竖挺未创建。墙饰条未创建。评定为合格。',
    submit_count = 1, updated_at = now();


-- 陶建灶 (ID: 6003123187)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123187', 64, '能够按照指导书步骤新建项目文件，但项目信息中的地址和能量设置未完成。系统设置中的“检查拼写”和“宏”设置缺失。可见性/图形控制操作存在错误，导致部分图元不显示。整体成果仅达到合格线。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 64, comment = '能够按照指导书步骤新建项目文件，但项目信息中的地址和能量设置未完成。系统设置中的“检查拼写”和“宏”设置缺失。可见性/图形控制操作存在错误，导致部分图元不显示。整体成果仅达到合格线。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123187', 60, '实验完成度较低，仅完成了工作平面设置和模型线绘制。模型文字未创建。修改命令中仅对齐和移动命令有操作记录，其他命令未练习。组的创建未完成。实验报告不完整，但提交了部分成果，勉强合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 60, comment = '实验完成度较低，仅完成了工作平面设置和模型线绘制。模型文字未创建。修改命令中仅对齐和移动命令有操作记录，其他命令未练习。组的创建未完成。实验报告不完整，但提交了部分成果，勉强合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123187', 61, '实验完成度较低，仅完成了窗标记族的族类别设置和子类别创建。符号线未绘制。三维模型族中仅完成了拉伸命令，融合、旋转、放样均未做。族的参数未添加。成果符合合格标准的下限。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 61, comment = '实验完成度较低，仅完成了窗标记族的族类别设置和子类别创建。符号线未绘制。三维模型族中仅完成了拉伸命令，融合、旋转、放样均未做。族的参数未添加。成果符合合格标准的下限。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123187', 62, '实验完成度较低，仅完成了内建体量的创建和简单拉伸。体量面创建建筑构件的操作大部分未完成。体量模型的编辑形状轮廓未使用。实验报告内容缺失较多，但提交了部分成果，勉强合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 62, comment = '实验完成度较低，仅完成了内建体量的创建和简单拉伸。体量面创建建筑构件的操作大部分未完成。体量模型的编辑形状轮廓未使用。实验报告内容缺失较多，但提交了部分成果，勉强合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123187', 66, '实验完成度较低，仅完成了标高的绘制和轴网的起始轴线。标高的复制和阵列未做。附加轴线未创建。标高修改操作正确。评定为合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 66, comment = '实验完成度较低，仅完成了标高的绘制和轴网的起始轴线。标高的复制和阵列未做。附加轴线未创建。标高修改操作正确。评定为合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123187', 61, '实验完成度较低，仅完成了结构柱的创建。梁和梁系统均未创建。柱的放置方法正确。提交了部分成果，勉强合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 61, comment = '实验完成度较低，仅完成了结构柱的创建。梁和梁系统均未创建。柱的放置方法正确。提交了部分成果，勉强合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123187', 66, '实验完成度较低，仅完成了基本墙体的创建。幕墙未创建。墙饰条和分隔条未涉及。墙体修改命令操作正确。提交了部分成果，勉强合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 66, comment = '实验完成度较低，仅完成了基本墙体的创建。幕墙未创建。墙饰条和分隔条未涉及。墙体修改命令操作正确。提交了部分成果，勉强合格。',
    submit_count = 1, updated_at = now();


-- 杨佳硕 (ID: 6003123200)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123200', 67, '学生完成度较低，仅完成了项目信息中少数几项和项目单位的设置。系统设置中的“硬件”和“文件位置”未按要求配置。图元属性和项目参数概念混淆。但能够正确创建项目文件并保存，故评定为合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 67, comment = '学生完成度较低，仅完成了项目信息中少数几项和项目单位的设置。系统设置中的“硬件”和“文件位置”未按要求配置。图元属性和项目参数概念混淆。但能够正确创建项目文件并保存，故评定为合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123200', 67, '学生能够设置工作平面并完成模型线绘制，但模型线的位置未按捕捉点绘制。模型文字创建成功但深度为0。偏移命令使用正确，但镜像命令操作错误。组的创建和编辑基本完成，但未将组转换为链接模型。评定为合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 67, comment = '学生能够设置工作平面并完成模型线绘制，但模型线的位置未按捕捉点绘制。模型文字创建成功但深度为0。偏移命令使用正确，但镜像命令操作错误。组的创建和编辑基本完成，但未将组转换为链接模型。评定为合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123200', 61, '学生能够按照步骤新建族，但后续操作基本未完成。窗标记族只绘制了部分符号线。拉伸命令的轮廓绘制正确但未完成拉伸。族文件保存但未载入测试。评定为合格，建议重新实验。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 61, comment = '学生能够按照步骤新建族，但后续操作基本未完成。窗标记族只绘制了部分符号线。拉伸命令的轮廓绘制正确但未完成拉伸。族文件保存但未载入测试。评定为合格，建议重新实验。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123200', 62, '学生能够按照步骤创建体量模型，但放样命令未完成。体量面创建楼板操作正确，但墙和屋顶未创建。体量楼层未生成。整体表现合格，但需大幅改进。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 62, comment = '学生能够按照步骤创建体量模型，但放样命令未完成。体量面创建楼板操作正确，但墙和屋顶未创建。体量楼层未生成。整体表现合格，但需大幅改进。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123200', 60, '学生能够按照步骤创建标高，但未设置平面视图类型。轴网创建中断，仅完成了一根轴线。附加轴线未涉及。整体表现合格，需大幅改进。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 60, comment = '学生能够按照步骤创建标高，但未设置平面视图类型。轴网创建中断，仅完成了一根轴线。附加轴线未涉及。整体表现合格，需大幅改进。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123200', 66, '学生能够创建结构柱并新建了300×300mm类型。梁的绘制未完成。梁系统未创建。柱的阵列操作正确。整体表现合格，但内容不完整。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 66, comment = '学生能够创建结构柱并新建了300×300mm类型。梁的绘制未完成。梁系统未创建。柱的阵列操作正确。整体表现合格，但内容不完整。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123200', 64, '学生能够创建墙体并正确设置高度。幕墙的绘制未完成。墙饰条创建但未完成。整体表现合格，但内容不完整。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 64, comment = '学生能够创建墙体并正确设置高度。幕墙的绘制未完成。墙饰条创建但未完成。整体表现合格，但内容不完整。',
    submit_count = 1, updated_at = now();


-- 戴雪强 (ID: 6003123202)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123202', 40, '学生未能完成大部分实验内容。项目信息未填写，系统设置基本未做。界面组件识别不清，无法区分项目浏览器和属性选项板。可见性/图形控制操作错误频出。实验报告缺失关键内容，建议重修该实验。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 40, comment = '学生未能完成大部分实验内容。项目信息未填写，系统设置基本未做。界面组件识别不清，无法区分项目浏览器和属性选项板。可见性/图形控制操作错误频出。实验报告缺失关键内容，建议重修该实验。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123202', 30, '学生未能完成工作平面设置，模型线绘制错误百出。模型文字未创建。修改命令基本未操作，仅完成了移动命令但位置错误。组的创建和编辑完全未做。实验成果严重不达标，评定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 30, comment = '学生未能完成工作平面设置，模型线绘制错误百出。模型文字未创建。修改命令基本未操作，仅完成了移动命令但位置错误。组的创建和编辑完全未做。实验成果严重不达标，评定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123202', 50, '学生未能正确选择族样板，使用了项目样板代替。窗标记族未创建。三维模型族仅尝试了拉伸但轮廓未闭合。族参数、可见性等均未设置。实验成果严重不达标，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 50, comment = '学生未能正确选择族样板，使用了项目样板代替。窗标记族未创建。三维模型族仅尝试了拉伸但轮廓未闭合。族参数、可见性等均未设置。实验成果严重不达标，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123202', 10, '学生未能正确创建内建体量，使用了常规模型代替。体量面创建建筑构件的操作完全未做。体量模型无任何形状。空心形状和分割路径均未涉及。实验成果严重不达标，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 10, comment = '学生未能正确创建内建体量，使用了常规模型代替。体量面创建建筑构件的操作完全未做。体量模型无任何形状。空心形状和分割路径均未涉及。实验成果严重不达标，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123202', 20, '学生未能正确创建标高，使用了楼层平面标记代替。轴网未创建。实验成果严重不达标，无有效内容。评定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 20, comment = '学生未能正确创建标高，使用了楼层平面标记代替。轴网未创建。实验成果严重不达标，无有效内容。评定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123202', 20, '学生未能正确创建结构柱和建筑柱，使用了常规模型代替。梁和梁系统均未创建。实验成果严重不达标，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 20, comment = '学生未能正确创建结构柱和建筑柱，使用了常规模型代替。梁和梁系统均未创建。实验成果严重不达标，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123202', 15, '学生未能正确创建墙体，使用了楼板代替。幕墙未创建。墙饰条和分隔条未涉及。实验成果严重不达标，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 15, comment = '学生未能正确创建墙体，使用了楼板代替。幕墙未创建。墙饰条和分隔条未涉及。实验成果严重不达标，不合格。',
    submit_count = 1, updated_at = now();


-- 陈金雍 (ID: 6003123205)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123205', 25, '实验成果严重不达标。未正确创建项目文件，而是误将Revit文件保存为CAD格式。项目设置和系统设置均未完成。对图元属性的理解完全错误。操作过程中频繁死机且未寻求帮助。评定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 25, comment = '实验成果严重不达标。未正确创建项目文件，而是误将Revit文件保存为CAD格式。项目设置和系统设置均未完成。对图元属性的理解完全错误。操作过程中频繁死机且未寻求帮助。评定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123205', 50, '实验报告内容与指导书要求严重偏离。工作平面未设置，模型线使用详图线代替。模型文字未创建。对齐和移动命令操作错误，导致图元错位。组的应用未涉及。建议重新学习该实验内容。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 50, comment = '实验报告内容与指导书要求严重偏离。工作平面未设置，模型线使用详图线代替。模型文字未创建。对齐和移动命令操作错误，导致图元错位。组的应用未涉及。建议重新学习该实验内容。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123205', 40, '实验报告内容与指导书要求严重偏离。族文件未创建。学生混淆了族和项目的概念。无任何三维模型族的创建记录。评定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 40, comment = '实验报告内容与指导书要求严重偏离。族文件未创建。学生混淆了族和项目的概念。无任何三维模型族的创建记录。评定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123205', 25, '实验报告内容与指导书要求严重偏离。体量模型未创建。学生混淆了体量与常规族的概念。无任何体量面创建构件的记录。评定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 25, comment = '实验报告内容与指导书要求严重偏离。体量模型未创建。学生混淆了体量与常规族的概念。无任何体量面创建构件的记录。评定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123205', 25, '实验报告内容与指导书要求严重偏离。标高和轴网均未创建。学生无法区分标高和轴网的概念。实验无有效成果，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 25, comment = '实验报告内容与指导书要求严重偏离。标高和轴网均未创建。学生无法区分标高和轴网的概念。实验无有效成果，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123205', 45, '实验报告内容与指导书要求严重偏离。结构构件均未创建。学生无法区分柱和梁的创建方法。评定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 45, comment = '实验报告内容与指导书要求严重偏离。结构构件均未创建。学生无法区分柱和梁的创建方法。评定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123205', 50, '实验报告内容与指导书要求严重偏离。墙体未创建或创建位置错误。幕墙概念完全错误。评定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 50, comment = '实验报告内容与指导书要求严重偏离。墙体未创建或创建位置错误。幕墙概念完全错误。评定为不合格。',
    submit_count = 1, updated_at = now();


-- 崔家政 (ID: 6003123247)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123247', 50, '学生未能掌握Revit基本概念，实验报告内容与指导书要求严重偏离。未设置任何项目信息和系统参数。可见性/图形控制未操作。界面操作生疏，无法独立完成基本命令。建议重新学习相关理论知识后再进行实验。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 50, comment = '学生未能掌握Revit基本概念，实验报告内容与指导书要求严重偏离。未设置任何项目信息和系统参数。可见性/图形控制未操作。界面操作生疏，无法独立完成基本命令。建议重新学习相关理论知识后再进行实验。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123247', 20, '学生缺席实验或提交成果为非本人完成。无法验证任何命令的操作能力。工作平面和模型线相关内容缺失。修改命令无操作记录。综合判定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 20, comment = '学生缺席实验或提交成果为非本人完成。无法验证任何命令的操作能力。工作平面和模型线相关内容缺失。修改命令无操作记录。综合判定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123247', 25, '学生缺席实验或提交成果为非本人完成。无法验证族创建能力。实验报告中无有效内容。判定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 25, comment = '学生缺席实验或提交成果为非本人完成。无法验证族创建能力。实验报告中无有效内容。判定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123247', 25, '学生缺席实验或提交成果为非本人完成。无法验证概念体量操作能力。实验报告中无有效内容。判定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 25, comment = '学生缺席实验或提交成果为非本人完成。无法验证概念体量操作能力。实验报告中无有效内容。判定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123247', 50, '学生缺席实验或提交成果为非本人完成。无法验证标高和轴网操作能力。判定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 50, comment = '学生缺席实验或提交成果为非本人完成。无法验证标高和轴网操作能力。判定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123247', 50, '学生缺席实验或提交成果为非本人完成。无法验证结构构件创建能力。判定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 50, comment = '学生缺席实验或提交成果为非本人完成。无法验证结构构件创建能力。判定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123247', 45, '学生缺席实验或提交成果为非本人完成。无法验证墙体和幕墙创建能力。判定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 45, comment = '学生缺席实验或提交成果为非本人完成。无法验证墙体和幕墙创建能力。判定为不合格。',
    submit_count = 1, updated_at = now();


-- 邱镜远 (ID: 6003123251)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123251', 15, '实验完成度极低，仅完成了软件启动和界面浏览。项目文件未保存，系统设置未做任何修改。实验报告空白或仅复制指导书文字。态度不端正，评定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 15, comment = '实验完成度极低，仅完成了软件启动和界面浏览。项目文件未保存，系统设置未做任何修改。实验报告空白或仅复制指导书文字。态度不端正，评定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123251', 50, '学生未能掌握基本绘图工具，模型线绘制无法完成闭合轮廓。模型文字放置在工作平面之外不可见。修剪/延伸命令导致图元丢失。组的概念完全错误，将不同图元随意组合。评定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 50, comment = '学生未能掌握基本绘图工具，模型线绘制无法完成闭合轮廓。模型文字放置在工作平面之外不可见。修剪/延伸命令导致图元丢失。组的概念完全错误，将不同图元随意组合。评定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123251', 35, '学生未能掌握族编辑器的基本操作，拉伸命令无法完成闭合轮廓。窗标记族的符号线未绘制。族参数添加错误导致族无法载入。整体表现极差，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 35, comment = '学生未能掌握族编辑器的基本操作，拉伸命令无法完成闭合轮廓。窗标记族的符号线未绘制。族参数添加错误导致族无法载入。整体表现极差，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123251', 45, '学生未能掌握体量编辑器的基本操作，拉伸命令无法完成闭合轮廓。体量面创建墙体操作失败多次。体量楼层概念完全错误。整体表现极差，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 45, comment = '学生未能掌握体量编辑器的基本操作，拉伸命令无法完成闭合轮廓。体量面创建墙体操作失败多次。体量楼层概念完全错误。整体表现极差，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123251', 40, '学生未能掌握标高工具的使用，绘制标高时选择了错误的视图（平面视图）。轴网绘制操作失败。整体表现极差，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 40, comment = '学生未能掌握标高工具的使用，绘制标高时选择了错误的视图（平面视图）。轴网绘制操作失败。整体表现极差，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123251', 20, '学生未能掌握结构柱的创建方法，放置操作失败。梁的绘制操作错误。梁系统概念完全错误。整体表现极差，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 20, comment = '学生未能掌握结构柱的创建方法，放置操作失败。梁的绘制操作错误。梁系统概念完全错误。整体表现极差，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123251', 40, '学生未能掌握墙体的绘制方法，墙体绘制无法闭合。幕墙创建操作失败。墙饰条未创建。整体表现极差，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 40, comment = '学生未能掌握墙体的绘制方法，墙体绘制无法闭合。幕墙创建操作失败。墙饰条未创建。整体表现极差，不合格。',
    submit_count = 1, updated_at = now();


-- 陆万城 (ID: 6003123264)
INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (1, '6003123264', 35, '学生缺席实验或提交成果为非本人完成。无法验证实验操作能力。项目信息与指导书要求完全不符，存在明显抄袭痕迹。综合判定为不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 35, comment = '学生缺席实验或提交成果为非本人完成。无法验证实验操作能力。项目信息与指导书要求完全不符，存在明显抄袭痕迹。综合判定为不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (2, '6003123264', 10, '实验成果极不完整，仅完成了软件打开和项目文件创建。工作平面设置、模型线、模型文字均未做。修改命令无任何使用痕迹。实验报告空白。态度不端正，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 10, comment = '实验成果极不完整，仅完成了软件打开和项目文件创建。工作平面设置、模型线、模型文字均未做。修改命令无任何使用痕迹。实验报告空白。态度不端正，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (3, '6003123264', 25, '实验成果极不完整，仅打开了族样板文件后未做任何修改即保存提交。无符号线，无三维几何图形，无参数。态度不端正，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 25, comment = '实验成果极不完整，仅打开了族样板文件后未做任何修改即保存提交。无符号线，无三维几何图形，无参数。态度不端正，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (4, '6003123264', 40, '实验成果极不完整，仅创建了空白体量文件。未创建任何形状。未从体量面创建任何建筑构件。态度不端正，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 40, comment = '实验成果极不完整，仅创建了空白体量文件。未创建任何形状。未从体量面创建任何建筑构件。态度不端正，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (5, '6003123264', 35, '实验成果极不完整，仅创建了项目文件但未创建任何标高和轴网。无修改操作。态度不端正，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 35, comment = '实验成果极不完整，仅创建了项目文件但未创建任何标高和轴网。无修改操作。态度不端正，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (6, '6003123264', 45, '实验成果极不完整，仅创建了项目文件但未创建任何结构构件。无任何操作记录。态度不端正，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 45, comment = '实验成果极不完整，仅创建了项目文件但未创建任何结构构件。无任何操作记录。态度不端正，不合格。',
    submit_count = 1, updated_at = now();

INSERT INTO public.submissions (experiment_id, student_id, score, comment, submit_count, updated_at)
VALUES (7, '6003123264', 40, '实验成果极不完整，仅创建了项目文件但未创建任何墙体。无任何操作记录。态度不端正，不合格。', 1, now())
ON CONFLICT (experiment_id, student_id) DO UPDATE
SET score = 40, comment = '实验成果极不完整，仅创建了项目文件但未创建任何墙体。无任何操作记录。态度不端正，不合格。',
    submit_count = 1, updated_at = now();


COMMIT;
